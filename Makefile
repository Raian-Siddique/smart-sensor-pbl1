DEVICE  = hx8k
PCF     = pinmap.pcf
BUILD   = ./build

export PATH := $(HOME)/oss-cad-suite/bin:$(PATH)

.PHONY: all clean burn1a burn1b burn1c burn2 burn3

all: task1a task1b task1c task2 pwm_module task3

# ── Build rules ────────────────────────────────────────────────────────────

define build_task
	mkdir -p $(BUILD)
	yosys -p "synth_ice40 -top top -json $(BUILD)/$(1).json" $(1).v
	nextpnr-ice40 --$(DEVICE) --json $(BUILD)/$(1).json --pcf $(PCF) --ignore-loops --asc $(BUILD)/$(1).asc
	icepack $(BUILD)/$(1).asc $(BUILD)/$(1).bin
endef

define build_task_multi
	mkdir -p $(BUILD)
	yosys -p "synth_ice40 -top top -json $(BUILD)/$(1).json" $(2)
	nextpnr-ice40 --$(DEVICE) --json $(BUILD)/$(1).json --pcf $(PCF) --ignore-loops --asc $(BUILD)/$(1).asc
	icepack $(BUILD)/$(1).asc $(BUILD)/$(1).bin
endef

task1a: task1a.v
	$(call build_task,task1a)

task1b: task1b.v
	$(call build_task,task1b)

task1c: task1c.v
	$(call build_task,task1c)

task2: task2.v
	$(call build_task,task2)

pwm_module: pwm_module.v
	$(call build_task,pwm_module)

task3: task3.v pwm_module.v
	$(call build_task_multi,task3,task3.v pwm_module.v)

# ── Simulation ─────────────────────────────────────────────────────────────

sim-%: %_tb.v %.v
	iverilog -o $(BUILD)/$*_sim $^
	vvp $(BUILD)/$*_sim -lxt2
	gtkwave $*.lxt &

# ── Flash to board ─────────────────────────────────────────────────────────

burn%: $(BUILD)/%.bin
	iceprog -S $<

# ── Cleanup ────────────────────────────────────────────────────────────────

clean:
	rm -rf $(BUILD)
