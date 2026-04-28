// Task 3a — PWM module
// Inputs:  PWM_CLK, DUTY_CYCLE[7:0]
// Output:  PWM_OUT

module pwm_module (
    input            PWM_CLK,
    input      [7:0] DUTY_CYCLE,
    output reg       PWM_OUT
);

    // TODO: 8-bit counter, PWM_OUT = 1 when counter < DUTY_CYCLE

endmodule
