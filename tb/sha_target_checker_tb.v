// Directed testbench for sha256_target_checker: tests valid match, miss with upload, and en=0 hold behavior
`timescale 1ns/1ps
module tb_sha256_target_checker;
    reg         clk, en;
    reg  [255:0] hash_value, target, prev_block_hash, merkle_root;
    reg  [31:0]  input_nonce, version, timestamp, bits, nonce;
    wire         valid, upload;
    wire [255:0] matched_hash, prev_block_hash_out, merkle_root_out;
    wire [31:0]  output_nonce, version_out, timestamp_out, bits_out, nonce_out;

    sha256_target_checker dut (
        .clk(clk),
        .hash_value(hash_value),
        .input_nonce(input_nonce),
        .target(target),
        .version(version),
        .prev_block_hash(prev_block_hash),
        .merkle_root(merkle_root),
        .timestamp(timestamp),
        .bits(bits),
        .nonce(nonce),
        .en(en),
        .valid(valid),
        .matched_hash(matched_hash),
        .upload(upload),
        .output_nonce(output_nonce),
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
        // Test 1: hash_value < target → valid=1, matched_hash=hash_value, upload=0, outputs pass through
        en = 1;
        hash_value      = {255'b0, 1'b1};
        target          = {8{32'hFFFFFFFF}};
        input_nonce     = 32'h00000010;
        version         = 32'h11111111;
        prev_block_hash = {8{32'h22222222}};
        merkle_root     = {8{32'h33333333}};
        timestamp       = 32'h44444444;
        bits            = 32'h55555555;
        nonce           = 32'h66666666;
        #10;
        if (!valid)                                                       $error("Test1: valid not asserted");
        if (matched_hash !== hash_value)                                  $error("Test1: matched_hash wrong");
        if (upload)                                                       $error("Test1: upload should be 0");
        if (output_nonce  !== input_nonce)                                $error("Test1: output_nonce wrong");
        if (version_out    !== version)                                   $error("Test1: version_out wrong");
        if (prev_block_hash_out !== prev_block_hash)                      $error("Test1: prev_block_hash_out wrong");
        if (merkle_root_out    !== merkle_root)                           $error("Test1: merkle_root_out wrong");
        if (timestamp_out  !== timestamp)                                 $error("Test1: timestamp_out wrong");
        if (bits_out       !== bits)                                      $error("Test1: bits_out wrong");
        if (nonce_out      !== nonce)                                     $error("Test1: nonce_out wrong");

        // Test 2: hash_value >= target and input_nonce=0xFFFFFFFF → valid=0, matched_hash=0, upload=1, outputs cleared
        hash_value      = target;
        input_nonce     = 32'hFFFFFFFF;
        version         = 32'hAAAAAAAA;
        prev_block_hash = {8{32'hBBBBBBBB}};
        merkle_root     = {8{32'hCCCCCCCC}};
        timestamp       = 32'hDDDDDDDD;
        bits            = 32'hEEEEEEEE;
        nonce           = 32'hFFFFFFFF;
        #10;
        if (valid)                                                        $error("Test2: valid should be 0");
        if (matched_hash !== {256{1'b0}})                                 $error("Test2: matched_hash not cleared");
        if (!upload)                                                      $error("Test2: upload not asserted");
        if (output_nonce !== 32'b0)                                       $error("Test2: output_nonce not cleared");
        if (version_out    !== 32'b0)                                     $error("Test2: version_out not cleared");
        if (prev_block_hash_out !== {256{1'b0}})                          $error("Test2: prev_block_hash_out not cleared");
        if (merkle_root_out    !== {256{1'b0}})                           $error("Test2: merkle_root_out not cleared");
        if (timestamp_out  !== 32'b0)                                     $error("Test2: timestamp_out not cleared");
        if (bits_out       !== 32'b0)                                     $error("Test2: bits_out not cleared");
        if (nonce_out      !== 32'b0)                                     $error("Test2: nonce_out not cleared");

        // Test 3: en=0 → valid=0, matched_hash=0, upload=0, hold other outputs
        en = 0;
        // change inputs
        hash_value      = {256{1'b1}};
        input_nonce     = 32'h12345678;
        version         = 32'h99999999;
        prev_block_hash = {8{32'hAAAAAAAA}};
        merkle_root     = {8{32'hBBBBBBBB}};
        timestamp       = 32'hCCCCCCCC;
        bits            = 32'hDDDDDDDD;
        nonce           = 32'hEEEEEEEE;
        #10;
        if (valid)                                                       $error("Test3: valid should be 0 when en=0");
        if (matched_hash !== {256{1'b0}})                                 $error("Test3: matched_hash should be 0 when en=0");
        if (upload)                                                      $error("Test3: upload should be 0 when en=0");
        if (output_nonce !== 32'b0)                                      $error("Test3: output_nonce should be 0 when en=0");
        if (version_out    !== 32'b0)                                     $error("Test3: version_out changed when en=0");
        if (prev_block_hash_out !== {256{1'b0}})                          $error("Test3: prev_block_hash_out changed when en=0");
        if (merkle_root_out    !== {256{1'b0}})                           $error("Test3: merkle_root_out changed when en=0");
        if (timestamp_out  !== 32'b0)                                     $error("Test3: timestamp_out changed when en=0");
        if (bits_out       !== 32'b0)                                     $error("Test3: bits_out changed when en=0");
        if (nonce_out      !== 32'b0)                                     $error("Test3: nonce_out changed when en=0");

        $display("All tests passed");
        $finish;
    end
endmodule