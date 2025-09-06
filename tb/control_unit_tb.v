// Directed testbench for control_unit: applies a valid pulse then verifies shifting ones

`timescale 1ns/1ps
module tb_control_unit;
    reg        clk;
    reg        valid;
    wire [196:0] ctrl;
    reg  [196:0] expected;
    integer    i;

    control_unit dut (
        .clk   (clk),
        .valid (valid),
        .ctrl  (ctrl)
    );

    initial 
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial 
    begin
        // Apply one-cycle valid and set initial expectation
        valid    = 1;
        expected = {196'b0, 1'b1};
        #10;

        // Release valid and begin directed shifting test
        valid = 0;
        for (i = 1; i < 20; i = i + 1) begin
            expected = {expected[195:0], 1'b1};
            #10;
            if (ctrl !== expected) begin
                $error("Mismatch at cycle %0d: got %b, expected %b", i, ctrl, expected);
            end
        end

        $display("Directed test completed");
        $finish;
    end
endmodule