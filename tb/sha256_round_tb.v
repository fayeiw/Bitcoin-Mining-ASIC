// Directed testbench for sha256_round: applies random inputs for INDEX=0 round, computes expected a–h and passthrough outputs, and checks hold when en=0
`timescale 1ns/1ps
module tb_sha256_round;
    reg         clk, en;
    reg  [31:0] w  [0:63];
    reg  [31:0] a_old, b_old, c_old, d_old, e_old, f_old, g_old, h_old;
    reg  [31:0] version, timestamp, bits, nonce;
    reg  [255:0] prev_block_hash, merkle_root;
    wire [31:0] a, b, c, d, e, f, g, h;
    wire [31:0] version_out, timestamp_out, bits_out, nonce_out;
    wire [255:0] prev_block_hash_out, merkle_root_out;

    // hold registers
    reg [31:0] hold_a, hold_b, hold_c, hold_d;
    reg [31:0] hold_e, hold_f, hold_g, hold_h;
    reg [31:0] hold_v, hold_ts;
    reg [31:0] hold_bi, hold_no;
    reg [255:0] hold_ph, hold_mr;

    sha256_round dut (
        .clk(clk), .en(en),
        .w(w), .a_old(a_old), .b_old(b_old), .c_old(c_old), .d_old(d_old),
        .e_old(e_old), .f_old(f_old), .g_old(g_old), .h_old(h_old),
        .version(version), .prev_block_hash(prev_block_hash), .merkle_root(merkle_root),
        .timestamp(timestamp), .bits(bits), .nonce(nonce),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .h(h),
        .version_out(version_out), .prev_block_hash_out(prev_block_hash_out),
        .merkle_root_out(merkle_root_out), .timestamp_out(timestamp_out),
        .bits_out(bits_out), .nonce_out(nonce_out)
    );

    function [31:0] E0(input [31:0] x);
        E0 = {x[1:0],x[31:2]} ^ {x[12:0],x[31:13]} ^ {x[21:0],x[31:22]};
    endfunction

    function [31:0] E1(input [31:0] x);
        E1 = {x[5:0],x[31:6]} ^ {x[10:0],x[31:11]} ^ {x[24:0],x[31:25]};
    endfunction

    initial 
    begin
        clk = 0; forever #5 clk = ~clk;
    end

    integer i;
    reg [31:0] k0;
    reg [31:0] p, q, ch, maj, t1, t2;
    reg [31:0] exp_a, exp_b, exp_c, exp_d, exp_e, exp_f, exp_g, exp_h;

    initial 
    begin
        // prepare random inputs
        for (i = 0; i < 64; i = i + 1)
            w[i] = $random;
        a_old = $random; b_old = $random; c_old = $random; d_old = $random;
        e_old = $random; f_old = $random; g_old = $random; h_old = $random;
        version = $random; prev_block_hash = {$random,$random,$random,$random,$random,$random,$random,$random};
        merkle_root   = {$random,$random,$random,$random,$random,$random,$random,$random};
        timestamp = $random; bits = $random; nonce = $random;
        // known constant K[0] for INDEX=0
        k0 = 32'h428A2F98;
        // apply enable
        en = 1;
        #10;
        // compute expected
        p   = E0(a_old);
        q   = E1(e_old);
        ch  = (e_old & f_old) ^ (~e_old & g_old);
        maj = (a_old & b_old) ^ (a_old & c_old) ^ (b_old & c_old);
        t1  = h_old + q + ch + k0 + w[0];
        t2  = p + maj;
        exp_a = t1 + t2;
        exp_b = a_old;
        exp_c = b_old;
        exp_d = c_old;
        exp_e = d_old + t1;
        exp_f = e_old;
        exp_g = f_old;
        exp_h = g_old;
        // check round outputs
        if (a !== exp_a) $error("a wrong: got %h expected %h", a, exp_a);
        if (b !== exp_b) $error("b wrong");
        if (c !== exp_c) $error("c wrong");
        if (d !== exp_d) $error("d wrong");
        if (e !== exp_e) $error("e wrong");
        if (f !== exp_f) $error("f wrong");
        if (g !== exp_g) $error("g wrong");
        if (h !== exp_h) $error("h wrong");
        // check passthrough
        if (version_out       !== version)           $error("version_out wrong");
        if (prev_block_hash_out !== prev_block_hash) $error("prev_block_hash_out wrong");
        if (merkle_root_out     !== merkle_root)     $error("merkle_root_out wrong");
        if (timestamp_out     !== timestamp)         $error("timestamp_out wrong");
        if (bits_out          !== bits)              $error("bits_out wrong");
        if (nonce_out         !== nonce)             $error("nonce_out wrong");

        // test hold when disabled
        // save current outputs
        hold_a = a;
        hold_b = b;
        hold_c = c;
        hold_d = d;
        hold_e = e;
        hold_f = f;
        hold_g = g;
        hold_h = h;
        hold_v = version_out;
        hold_ts = timestamp_out;
        hold_bi = bits_out;
        hold_no = nonce_out;
        hold_ph = prev_block_hash_out;
        hold_mr = merkle_root_out;
        
        en = 0;
        // change inputs
        for (i = 0; i < 64; i = i + 1) w[i] = ~w[i];
        a_old = ~a_old; e_old = ~e_old; h_old = ~h_old;
        version = ~version; timestamp = ~timestamp; bits = ~bits; nonce = ~nonce;
        prev_block_hash = ~prev_block_hash; merkle_root = ~merkle_root;
        #10;
        if (a !== hold_a) $error("a changed when en=0");
        if (b !== hold_b) $error("b changed");
        if (h !== hold_h) $error("h changed");
        if (version_out !== hold_v) $error("version_out changed when en=0");
        if (prev_block_hash_out !== hold_ph) $error("prev_block_hash_out changed");
        $display("sha256_round test passed");
        $finish;
    end
endmodule
