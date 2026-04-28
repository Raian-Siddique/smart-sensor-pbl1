// Task 3b — LED fader using PWM module
// Fades all 8 LEDs from low→high→low→... continuously
// PWM_CLK frequency chosen: ~1 kHz (12MHz / 12000)
// Reason: 1 kHz is above the 50 Hz flicker threshold so LEDs appear smooth,
//         and gives 256 steps per PWM cycle for visible dimming.

module top (
    input        hwclk,
    output [7:0] LED
);

    // TODO: prescaler → PWM_CLK
    //       controller sweeping DUTY_CYCLE 0→255→0
    //       instantiate pwm_module, connect PWM_OUT to all 8 LEDs

endmodule
