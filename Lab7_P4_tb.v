module tb_sipo_shift_register;

    // Inputs
    reg clk;
    reg reset;
    reg serial_in;

    // Outputs
    wire [3:0] parallel_out;

    // Instantiate the Unit Under Test (UUT)
    sipo_shift_register uut (
        .clk(clk),
        .reset(reset),
        .serial_in(serial_in),
        .parallel_out(parallel_out)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 0;
        serial_in = 0;

       
        // Apply reset
        reset = 1;
        #10;
        reset = 0;

        // Feed the sequence: 1, 0, 1, 1
        
        
        // Feed zeros to flush out the register
        serial_in = 0; #20;

        
    end
    
endmodule