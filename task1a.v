// Task 1a - Gate Level: 2-to-1 Multiplexer
// OUT = (A AND NOT(X)) OR (B AND X)

module top (
    input  A,
    input  X,
    input  B,
    output OUT
);

    wire X_not;      // wire to carry the result of NOT(X)
    wire and1_out;   // wire to carry the result of A AND NOT(X)
    wire and2_out;   // wire to carry the result of B AND X

    not  g1 (X_not,    X);           // gate 1: flip X
    and  g2 (and1_out, A, X_not);    // gate 2: A AND NOT(X)
    and  g3 (and2_out, B, X);        // gate 3: B AND X
    or   g4 (OUT,      and1_out, and2_out); // gate 4: combine both

endmodule
