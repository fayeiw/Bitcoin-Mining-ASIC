// Directed testbench for second_weight_padder: applies en to pad input_data and forwards outputs, then verifies outputs hold when en=0
`timescale 1ns/1ps
module tb_second_weight_padder;
    reg         clk, en;
    reg [255:0] input_data;
    reg [31:0]  version, timestamp, bits, nonce;
    reg [255:0] prev_block_hash, merkle_root;
    wire [511:0] padded_data;
    wire [31:0] version_out, timestamp_out, bits_out, nonce_out;
    wire [255:0] prev_block_hash_out, merkle_root_out;
    
    second_weight_padder dut (
        .clk(clk),
        .en(en),
        .input_data(input_data),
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
        // initialize inputs
        input_data      = 256'h0123456789ABCDEF_FEDCBA9876543210_0011223344556677_8899AABBCCDDEEFF;
        version         = 32'hDEADBEEF;
        prev_block_hash = 256'hAAAABBBBCCCCDDDD_EEEEFFFF00001111_2233445566778899_AABBCCDDEEFF0011;
        merkle_root     = 256'h1111222233334444_5555666677778888_9999AAAABBBBCCCC_DDDDFFFF0000EEEE;
        timestamp       = 32'h12345678;
        bits            = 32'h9ABCDEF0;
        nonce           = 32'h0FEDCBA9;

        // apply enable and check padding and forwarding
        en = 1; #10;
        if (padded_data !== {256'b0, input_data})
            $error("Padded data wrong: got %h", padded_data);
        if (version_out !== version)                   $error("version_out wrong");
        if (prev_block_hash_out !== prev_block_hash)   $error("prev_block_hash_out wrong");
        if (merkle_root_out !== merkle_root)           $error("merkle_root_out wrong");
        if (timestamp_out !== timestamp)               $error("timestamp_out wrong");
        if (bits_out !== bits)                         $error("bits_out wrong");
        if (nonce_out !== nonce)                       $error("nonce_out wrong");

        // change inputs, disable and verify outputs hold
        input_data      = 256'hFFFFFFFFFFFFFFFF_FFFFFFFFFFFFFFFF_FFFFFFFFFFFFFFFF_FFFFFFFFFFFFFFFF;
        version         = 32'hAAAAAAAA;
        prev_block_hash = 256'hBBBBBBBBBBBBBBBB_BBBBBBBBBBBBBBBB_BBBBBBBBBBBBBBBB_BBBBBBBBBBBBBBBB;
        merkle_root     = 256'hCCCCCCCCCCCCCCCC_CCCCCCCCCCCCCCCC_CCCCCCCCCCCCCCCC_CCCCCCCCCCCCCCCC;
        timestamp       = 32'h87654321;
        bits            = 32'h0FEDCBA9;
        nonce           = 32'h12345678;
        en = 0; #10;
        if (padded_data !== {256'b0, 256'h0123456789ABCDEF_FEDCBA9876543210_0011223344556677_8899AABBCCDDEEFF})
            $error("Padded data changed when disabled");
        if (version_out !== 32'hDEADBEEF)             $error("version_out changed when disabled");
        if (prev_block_hash_out !== 256'hAAAABBBBCCCCDDDD_EEEEFFFF00001111_2233445566778899_AABBCCDDEEFF0011)
            $error("prev_block_hash_out changed when disabled");
        if (merkle_root_out !== 256'h1111222233334444_5555666677778888_9999AAAABBBBCCCC_DDDDFFFF0000EEEE)
            $error("merkle_root_out changed when disabled");
        if (timestamp_out !== 32'h12345678)            $error("timestamp_out changed when disabled");
        if (bits_out !== 32'h9ABCDEF0)                 $error("bits_out changed when disabled");
        if (nonce_out !== 32'h0FEDCBA9)                $error("nonce_out changed when disabled");

        $display("Test passed");
        $finish;
    end
endmodule
