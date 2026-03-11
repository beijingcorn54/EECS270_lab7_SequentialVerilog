`timescale 1ns / 1ns

module sipo_shift_register (
    input wire clk,
    input wire reset,
    input wire serial_in,
    output reg [3:0] parallel_out
);

    always @(posedge clk) begin
        if (reset) begin
            // what should happen on reset?

        end else begin
            // what should happen here?

        end
    end

endmodule
