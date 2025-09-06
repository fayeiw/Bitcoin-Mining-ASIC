// Directed TB for nonce_generator: checks reset behavior, increment when en=1, and hold when en=0
`timescale 1ns/1ps
module tb_nonce_generator;
    reg        clk, en, reset;
    wire [31:0] nonce;
    reg [31:0] expected;
    integer    i;

    nonce_generator dut (
        .clk   (clk),
        .en    (en),
        .reset (reset),
        .nonce (nonce)
    );

    initial 
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial 
    begin
        reset    = 1;
        en       = 0;
        expected = 0;
        #10;
        reset = 0;
        #10;
        if (nonce !== expected)
            $error("After reset: got %0d, expected %0d", nonce, expected);

        en = 1;
        for (i = 1; i <= 5; i = i + 1) 
        begin
            expected = expected + 1;
            #10;
            if (nonce !== expected)
                $error("Increment cycle %0d: got %0d, expected %0d", i, nonce, expected);
        end
        en = 0;
        for (i = 1; i <= 3; i = i + 1) 
        begin
            #10;
            if (nonce !== expected)
                $error("Hold cycle %0d: got %0d, expected %0d", i, nonce, expected);
        end
        $display("Directed test completed");
        $finish;
    end
endmodule
