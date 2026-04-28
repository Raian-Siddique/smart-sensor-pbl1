// Task 2 - 8-bit binary counter, increments 3x per second
// Clock: 12 MHz → increment every 4,000,000 ticks (12,000,000 / 3)

module top (
    input        hwclk,
    output [7:0] LED
);

    reg [21:0] prescaler;  // counts up to 4,000,000 (needs 22 bits)
    reg  [7:0] counter;    // 8-bit value shown on LEDs

    always @(posedge hwclk) begin
        if (prescaler == 4_000_000 - 1) begin
            prescaler <= 0;
            counter   <= counter + 1;
        end else begin
            prescaler <= prescaler + 1;
        end
    end

    assign LED = counter;

endmodule
