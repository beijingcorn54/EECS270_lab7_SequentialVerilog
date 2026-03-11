`timescale 1ns/1ns

// 3a. Implement a Positive Level-Sensitive JK-Latch
module Positive_JK_FF(
    input J, K, CLK,
    output out
);

    // Declare your state/next-state variables
    reg Q;
    // Initial state
    assign out = Q;

    // HINT: Combine J and K into a single 2-bit wire
    // Look up concatenation in Verilog
    // Write JK assign statement below
    wire [1:0] JK;
    assign JK = {J, K};
    // State Transistions
    always @(*) begin
        if (CLK) begin
            case (JK)
                2'b00: Q = Q;     // HOLD
                2'b01: Q = 1'b0;  // RESET
                2'b10: Q = 1'b1;  // SET
                2'b11: Q = ~Q;    // TOGGLE
            endcase
        end
        else begin
            Q = Q; // hold when CLK is LOW
        end
    end

    // State Update

    // Output Logic
    // HINT: Your output is just your state here
    assign out = Q;


endmodule

// 3b. Make sure your FF work as intended
module TestPart3;
    reg J, K, CLK;
    wire Q_FF;

    // The different states of JK
    parameter HOLD =   2'b00;
    parameter RESET =  2'b01;
    parameter SET =    2'b10;
    parameter TOGGLE = 2'b11;

    Positive_JK_FF dff(J, K, CLK, Q_FF);

    // Initializing CLK to be 0 at t=0
    // Every 5 time units, flip the clock
    initial CLK = 0;
    always #5 CLK = ~CLK;

    initial begin
        // Initializing Q to be 0
        // Using concatentation to set multiple bits
        {J, K} = RESET; #10;
        
        // Setting Q to high and holding it
        {J, K} = SET; #10;
        {J, K} = HOLD; #10;

        // Should see Q flip every 10 ns
        {J, K} = TOGGLE;
    end

endmodule