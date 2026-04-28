// Task 1c - Behavioral Level: 2-to-1 Multiplexer
// If X=0, output A. If X=1, output B.

module top (
    input  A,
    input  X,
    input  B,
    output reg OUT
);

    always @(*) begin
        if (X == 0)
            OUT = A;
        else
            OUT = B;
    end

endmodule
