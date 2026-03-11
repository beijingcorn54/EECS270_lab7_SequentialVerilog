`timescale 1ns/1ns

// 1a. Implement an SR-Latch
module SR_Latch(
    input S, R,
    output Q
);
    // NOTE: Must make QB an internal wire
wire QB;
nor g_QB(QB, S, Q);
nor g_Q(Q, R, QB);

endmodule

// 1b. Implement a Positive Level-Sensitive D-Latch
module Positive_D_Latch(
    input D, CLK,
    output Q
);
wire nD, S, R;

not g_nD(nD, D);
and g_S(S, D, CLK);
and g_R(R, nD, CLK);

SR_Latch sr_latch_mod(.Q(Q), .S(S), .R(R));

endmodule

// 1c. Implement a Positive Edge-Triggered D-Flip Flop
module Positive_D_FF(
    input D, CLK,
    output Q
);
wire CL, CF, QL;

not g_CL(CL, CLK);
not g_CF(CF, CL);

Positive_D_Latch leader(.D(D), .CLK(CL), .Q(QL));
Positive_D_Latch follower(.D(QL), .CLK(CF), .Q(Q));

endmodule

// 1d. Make sure your FF and Latch work as intended
module TestPart1;
    reg D, CLK;
    wire Q_FF, Q_Latch;

    // Instantiating both modules for testing
    Positive_D_FF dff(D, CLK, Q_FF);
    Positive_D_Latch dlatch(D, CLK, Q_Latch);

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