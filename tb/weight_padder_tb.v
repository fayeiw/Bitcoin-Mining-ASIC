// Directed testbench for weight_padder: applies enable to pad concatenation and checks outputs, then disables to verify hold
`timescale 1ns/1ps
module tb_weight_padder;
    reg         clk, en;
    reg [31:0]  version, timestamp, bits, nonce;
    reg [255:0] prev_block_hash, merkle_root;
    wire [1023:0] padded_data;
    wire [31:0]  version_out, timestamp_out, bits_out, nonce_out;
    wire [255:0] prev_block_hash_out, merkle_root_out;

    reg [1023:0] expected_pad;

    weight_padder dut (
        .clk(clk),
        .en(en),
        .version(version),
        .prev_block_hash(prev_block_hash),
        .merkle_root(merkle_root),
        .timestamp(timestamp),
        .bits(bits),
        .nonce(nonce),
        .padded_data(padded_data),
        .version_out(version_out),
        .prev_block_hash_out(prev_block_hash_out),
        .merkle_root_out(merkle_root_out),
        .timestamp_out(timestamp_out),
        .bits_out(bits_out),
        .nonce_out(nonce_out)
    );

    initial 
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial 
    begin
        version         = 32'hA5A5A5A5;
        prev_block_hash = {8{32'h12345678}};
        merkle_root     = {8{32'h9ABCDEF0}};
        timestamp       = 32'h0F0F0F0F;
        bits            = 32'hF0F0F0F0;
        nonce           = 32'h55AA55AA;

        en = 1;
        #10;
        expected_pad = {version, prev_block_hash, merkle_root, timestamp, bits, nonce, 8'b10000000, 312'b0, 64'd640};
        if (padded_data !== expected_pad)      $error("padded_data wrong");
        if (version_out !== version)           $error("version_out wrong");
        if (prev_block_hash_out !== prev_block_hash) $error("prev_block_hash_out wrong");
        if (merkle_root_out !== merkle_root)   $error("merkle_root_out wrong");
        if (timestamp_out !== timestamp)       $error("timestamp_out wrong");
        if (bits_out !== bits)                 $error("bits_out wrong");
        if (nonce_out !== nonce)               $error("nonce_out wrong");

        version         = 32'hFFFFFFFF;
        prev_block_hash = {8{32'h00000000}};
        merkle_root     = {8{32'h11111111}};
        timestamp       = 32'h22222222;
        bits            = 32'h33333333;
        nonce           = 32'h44444444;

        en = 0;
        #10;
        if (padded_data !== expected_pad)      $error("padded_data changed when disabled");
        if (version_out !== 32'hA5A5A5A5)       $error("version_out changed when disabled");
        if (prev_block_hash_out !== {8{32'h12345678}}) $error("prev_block_hash_out changed when disabled");
        if (merkle_root_out !== {8{32'h9ABCDEF0}})    $error("merkle_root_out changed when disabled");
        if (timestamp_out !== 32'h0F0F0F0F)             $error("timestamp_out changed when disabled");
        if (bits_out !== 32'hF0F0F0F0)                   $error("bits_out changed when disabled");
        if (nonce_out !== 32'h55AA55AA)                 $error("nonce_out changed when disabled");

        $display("Test passed");
        $finish;
    end
endmodule