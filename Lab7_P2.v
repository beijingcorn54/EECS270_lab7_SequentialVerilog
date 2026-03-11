`timescale 1ns/1ns

// 2a. Implement a Negative Level-Sensitive D-Latch
module Negative_D_Latch(
    input D, CLK,
    output Q
);
wire nD, nCLK, S, R;

not g_nD(nD, D);
not g_nCLK(nCLK, CLK);
and g_S(S, D, nCLK);
and g_R(R, nD, nCLK);

SR_Latch sr_latch_mod(.Q(Q), .S(S), .R(R));

endmodule

// 2b. Implement a Negative Edge-Triggered D Flip-Flop
module Negative_D_FF(
    input D, CLK,
    output Q
);
wire QL;

not g_nCLK(nCLK, CLK);

Positive_D_Latch leader(.D(D), .CLK(CLK), .Q(QL));
Positive_D_Latch follower(.D(QL), .CLK(nCLK), .Q(Q));

endmodule

// 2c. Make sure your FF and Latch work as intended
module TestPart2;
    reg D, CLK;
    wire Q_FF, Q_Latch;

    // Instantiating both modules for testing
    Negative_D_FF dff(D, CLK, Q_FF);
    Negative_D_Latch dlatch(D, CLK, Q_Latch);

    // Initializing CLK to 0 at t=0
    // Toggling every 5 time units
    initial CLK = 0;
    always #5 CLK = ~CLK;

    initial begin
        // Initializing Q to be 0
        // Letting everything settle
        D = 0; #10;
        
        // Do the outputs differ here?
        D = 1; #10;
        D = 0; #10;

        // How about here?
        // Does it make sense?
        D = 1; #2;
        D = 0; #2;
        D = 1; #2;
        D = 0; #2;
        D = 1;
    end

endmodule