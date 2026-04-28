// Task 1b - Dataflow Level: 2-to-1 Multiplexer
// OUT = (A AND NOT(X)) OR (B AND X)

module top (
    input  A,
    input  X,
    input  B,
    output OUT
);

    assign OUT = (~X & A) | (X & B);

endmodule
