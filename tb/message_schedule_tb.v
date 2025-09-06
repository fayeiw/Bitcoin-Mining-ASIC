// Directed testbench for message_schedule: applies reset, feeds a non-trivial block, computes expected message schedule words and checks all outputs
`timescale 1ns/1ps
module tb_message_schedule;
    reg clk, rst, en;
    reg [31:0] version, timestamp, bits, nonce;
    reg [255:0] prev_block_hash, merkle_root;
    reg [511:0] block;
    wire [31:0] w [0:63];
    wire [31:0] a,b,c,d,e,f,g,h;
    wire [1023:0] padded_data;
    wire [31:0] version_out, timestamp_out, bits_out, nonce_out;
    wire [255:0] prev_block_hash_out, merkle_root_out;
    reg [31:0] expected_w [0:63];
    integer i;

    function [31:0] sigma0(input [31:0] x);
        sigma0 = {x[6:0],x[31:7]} ^ {x[17:0],x[31:18]} ^ (x >> 3);
    endfunction
    function [31:0] sigma1(input [31:0] x);
        sigma1 = {x[16:0],x[31:17]} ^ {x[18:0],x[31:19]} ^ (x >> 10);
    endfunction

    message_schedule dut (
        .clk(clk), .rst(rst), .en(en),
        .version(version), .prev_block_hash(prev_block_hash),
        .merkle_root(merkle_root), .timestamp(timestamp),
        .bits(bits), .nonce(nonce),
        .block(block),
        .w(w), .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .h(h),
        .padded_data(padded_data),
        .version_out(version_out), .prev_block_hash_out(prev_block_hash_out),
        .merkle_root_out(merkle_root_out), .timestamp_out(timestamp_out),
        .bits_out(bits_out), .nonce_out(nonce_out)
    );

    initial 
    begin
        clk = 0; forever #5 clk = ~clk;
    end

    initial 
    begin
        rst = 1; en = 0;
        version = 32'hDEADBEEF;
        prev_block_hash = 256'h0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF;
        merkle_root    = 256'hFEDCBA9876543210FEDCBA9876543210FEDCBA9876543210FEDCBA9876543210;
        timestamp = 32'h12345678;
        bits      = 32'h9ABCDEF0;
        nonce     = 32'h0FEDCBA9;
        block = {
            32'h00010203,32'h04050607,32'h08090A0B,32'h0C0D0E0F,
            32'hF0E0D0C0,32'hB0A09080,32'h70605040,32'h30201000,
            32'h89ABCDEF,32'h76543210,32'hFFEEDDCC,32'hBBAA9988,
            32'h11223344,32'h55667788,32'h99AABBCC,32'hDDEEFF00
        };
        #20 rst = 0;
        #10 en = 1; #10 en = 0; #10;
        for (i = 0; i < 16; i = i + 1)
            expected_w[i] = block[511-32*i -: 32];
        for (i = 16; i < 64; i = i + 1)
            expected_w[i] = sigma1(expected_w[i-2]) + expected_w[i-7] + sigma0(expected_w[i-15]) + expected_w[i-16];
        for (i = 0; i < 64; i = i + 1)
            if (w[i] !== expected_w[i])
                $error("w[%0d] wrong: got %h expected %h", i, w[i], expected_w[i]);
        if (a !== 32'h6a09e667)            $error("a wrong");
        if (b !== 32'hbb67ae85)            $error("b wrong");
        if (c !== 32'h3c6ef372)            $error("c wrong");
        if (d !== 32'ha54ff53a)            $error("d wrong");
        if (e !== 32'h510e527f)            $error("e wrong");
        if (f !== 32'h9b05688c)            $error("f wrong");
        if (g !== 32'h1f83d9ab)            $error("g wrong");
        if (h !== 32'h5be0cd19)            $error("h wrong");
        if (version_out !== version)       $error("version_out wrong");
        if (prev_block_hash_out !== prev_block_hash) $error("prev_block_hash_out wrong");
        if (merkle_root_out   !== merkle_root)       $error("merkle_root_out wrong");
        if (timestamp_out     !== timestamp)         $error("timestamp_out wrong");
        if (bits_out          !== bits)              $error("bits_out wrong");
        if (nonce_out         !== nonce)             $error("nonce_out wrong");
        $display("Test passed");
        $finish;
    end
endmodule
