module bitcoin_mining_asic(
    input clk,
    input [31:0] version,
    input [255:0] prev_block_hash,
    input [255:0] merkle_root,
    input [31:0] timestamp,
    input [31:0] bits,
    input [255:0] target,
    output valid,
    output [255:0] hash,
    output upload,
    output [31:0] bit_version_out,
    output [255:0] bit_prev_block_hash_out,
    output [255:0] bit_merkle_root_out,
    output [31:0] bit_timestamp_out,
    output [31:0] bit_bits_out,
    output [31:0] bit_nonce_out
);

  wire [197:0] ctrl;

  wire [63:0] en1;
  wire [63:0] en2;
  wire [63:0] en3;

  genvar gi;
  generate
      for (gi = 0; gi < 64; gi = gi + 1)
      begin : EN_MAP
          assign en1[gi] = ctrl[gi + 2];
          assign en2[gi] = ctrl[gi + 67];
          assign en3[gi] = ctrl[gi + 133];
      end
  endgenerate

  wire [31:0] nonce_wire;
  nonce_generator u_nonce_gen(
      .clk(clk),
      .en(1'b1),
      .reset(1'b0),
      .nonce(nonce_wire)
  );

  reg [31:0]  pad1_version_reg;
  reg [255:0] pad1_prev_block_hash_reg;
  reg [255:0] pad1_merkle_root_reg;
  reg [31:0]  pad1_timestamp_reg;
  reg [31:0]  pad1_bits_reg;
  reg [31:0]  nonce_reg;

  wire [1023:0] padded_data_wire1;
  wire [31:0]   pad1_version_wire;
  wire [255:0]  pad1_prev_block_hash_wire;
  wire [255:0]  pad1_merkle_root_wire;
  wire [31:0]   pad1_timestamp_wire;
  wire [31:0]   pad1_bits_wire;
  wire [31:0]   pad1_nonce_wire;

  weight_padder u_pad1(
      .clk(clk),
      .en(ctrl[0]),
      .version(pad1_version_reg),
      .prev_block_hash(pad1_prev_block_hash_reg),
      .merkle_root(pad1_merkle_root_reg),
      .timestamp(pad1_timestamp_reg),
      .bits(pad1_bits_reg),
      .nonce(nonce_reg),
      .padded_data(padded_data_wire1),
      .version_out(pad1_version_wire),
      .prev_block_hash_out(pad1_prev_block_hash_wire),
      .merkle_root_out(pad1_merkle_root_wire),
      .timestamp_out(pad1_timestamp_wire),
      .bits_out(pad1_bits_wire),
      .nonce_out(pad1_nonce_wire)
  );

  reg  [1023:0] padded_data_reg1;
  wire [511:0]  first_block;
  wire [511:0]  second_block;
  assign first_block  = padded_data_reg1[511:0];
  assign second_block = padded_data_reg1[1023:512];

  reg  [511:0]  first_block_reg;
  reg  [31:0]   sched1_version_reg;
  reg  [255:0]  sched1_prev_block_hash_reg;
  reg  [255:0]  sched1_merkle_root_reg;
  reg  [31:0]   sched1_timestamp_reg;
  reg  [31:0]   sched1_bits_reg;
  reg  [31:0]   sched1_nonce_reg;

  wire [2047:0] w1_bus;
  wire [31:0] a_wire;
  wire [31:0] b_wire;
  wire [31:0] c_wire;
  wire [31:0] d_wire;
  wire [31:0] e_wire;
  wire [31:0] f_wire;
  wire [31:0] g_wire;
  wire [31:0] h_wire;
  wire [31:0]  sched1_version_wire;
  wire [255:0] sched1_prev_block_hash_wire;
  wire [255:0] sched1_merkle_root_wire;
  wire [31:0]  sched1_timestamp_wire;
  wire [31:0]  sched1_bits_wire;
  wire [31:0]  sched1_nonce_wire;

  message_schedule u_sched1(
      .clk(clk),
      .rst(1'b0),
      .en(ctrl[1]),
      .block(first_block_reg),
      .version(sched1_version_reg),
      .prev_block_hash(sched1_prev_block_hash_reg),
      .merkle_root(sched1_merkle_root_reg),
      .timestamp(sched1_timestamp_reg),
      .bits(sched1_bits_reg),
      .nonce(sched1_nonce_reg),
      .w(w1_bus),
      .a(a_wire),
      .b(b_wire),
      .c(c_wire),
      .d(d_wire),
      .e(e_wire),
      .f(f_wire),
      .g(g_wire),
      .h(h_wire),
      .version_out(sched1_version_wire),
      .prev_block_hash_out(sched1_prev_block_hash_wire),
      .merkle_root_out(sched1_merkle_root_wire),
      .timestamp_out(sched1_timestamp_wire),
      .bits_out(sched1_bits_wire),
      .nonce_out(sched1_nonce_wire)
  );

  reg [2047:0] w1_reg;
  reg [31:0]  a_reg;
  reg [31:0]  b_reg;
  reg [31:0]  c_reg;
  reg [31:0]  d_reg;
  reg [31:0]  e_reg;
  reg [31:0]  f_reg;
  reg [31:0]  g_reg;
  reg [31:0]  h_reg;
  reg [31:0]  pipe1_version_reg;
  reg [255:0] pipe1_prev_block_hash_reg;
  reg [255:0] pipe1_merkle_root_reg;
  reg [31:0]  pipe1_timestamp_reg;
  reg [31:0]  pipe1_bits_reg;
  reg [31:0]  pipe1_nonce_reg;

  wire [255:0] int_hash1_wire;
  wire [255:0] H1_bus;
  wire [31:0]  pipe1_version_wire;
  wire [255:0] pipe1_prev_block_hash_wire;
  wire [255:0] pipe1_merkle_root_wire;
  wire [31:0]  pipe1_timestamp_wire;
  wire [31:0]  pipe1_bits_wire;
  wire [31:0]  pipe1_nonce_wire;

  sha256_pipeline u_sha1(
      .clk(clk),
      .rst(1'b0),
      .en(en1),
      .w(w1_reg),
      .a_init(a_reg),
      .b_init(b_reg),
      .c_init(c_reg),
      .d_init(d_reg),
      .e_init(e_reg),
      .f_init(f_reg),
      .g_init(g_reg),
      .h_init(h_reg),
      .version(pipe1_version_reg),
      .prev_block_hash(pipe1_prev_block_hash_reg),
      .merkle_root(pipe1_merkle_root_reg),
      .timestamp(pipe1_timestamp_reg),
      .bits(pipe1_bits_reg),
      .nonce(pipe1_nonce_reg),
      .final_digest(int_hash1_wire),
      .H(H1_bus),
      .version_out(pipe1_version_wire),
      .prev_block_hash_out(pipe1_prev_block_hash_wire),
      .merkle_root_out(pipe1_merkle_root_wire),
      .timestamp_out(pipe1_timestamp_wire),
      .bits_out(pipe1_bits_wire),
      .nonce_out(pipe1_nonce_wire)
  );

  reg [31:0]  sched2_version_reg;
  reg [255:0] sched2_prev_block_hash_reg;
  reg [255:0] sched2_merkle_root_reg;
  reg [31:0]  sched2_timestamp_reg;
  reg [31:0]  sched2_bits_reg;
  reg [31:0]  sched2_nonce_reg;

  wire [2047:0] w2_bus;
  wire [31:0]  sched2_version_wire;
  wire [255:0] sched2_prev_block_hash_wire;
  wire [255:0] sched2_merkle_root_wire;
  wire [31:0]  sched2_timestamp_wire;
  wire [31:0]  sched2_bits_wire;
  wire [31:0]  sched2_nonce_wire;

  wire [31:0] a_dum;
  wire [31:0] b_dum;
  wire [31:0] c_dum;
  wire [31:0] d_dum;
  wire [31:0] e_dum;
  wire [31:0] f_dum;
  wire [31:0] g_dum;
  wire [31:0] h_dum;

  message_schedule u_sched2(
      .clk(clk),
      .rst(1'b0),
      .en(ctrl[66]),
      .block(second_block),
      .version(sched2_version_reg),
      .prev_block_hash(sched2_prev_block_hash_reg),
      .merkle_root(sched2_merkle_root_reg),
      .timestamp(sched2_timestamp_reg),
      .bits(sched2_bits_reg),
      .nonce(sched2_nonce_reg),
      .w(w2_bus),
      .a(a_dum),
      .b(b_dum),
      .c(c_dum),
      .d(d_dum),
      .e(e_dum),
      .f(f_dum),
      .g(g_dum),
      .h(h_dum),
      .version_out(sched2_version_wire),
      .prev_block_hash_out(sched2_prev_block_hash_wire),
      .merkle_root_out(sched2_merkle_root_wire),
      .timestamp_out(sched2_timestamp_wire),
      .bits_out(sched2_bits_wire),
      .nonce_out(sched2_nonce_wire)
  );

  reg [2047:0] w2_reg;

  reg [31:0] a2_init;
  reg [31:0] b2_init;
  reg [31:0] c2_init;
  reg [31:0] d2_init;
  reg [31:0] e2_init;
  reg [31:0] f2_init;
  reg [31:0] g2_init;
  reg [31:0] h2_init;

  reg [31:0]  pipe2_version_reg;
  reg [255:0] pipe2_prev_block_hash_reg;
  reg [255:0] pipe2_merkle_root_reg;
  reg [31:0]  pipe2_timestamp_reg;
  reg [31:0]  pipe2_bits_reg;
  reg [31:0]  pipe2_nonce_reg;

  wire [255:0] int_hash2_wire;
  wire [255:0] H2_bus;
  wire [31:0]  pipe2_version_wire;
  wire [255:0] pipe2_prev_block_hash_wire;
  wire [255:0] pipe2_merkle_root_wire;
  wire [31:0]  pipe2_timestamp_wire;
  wire [31:0]  pipe2_bits_wire;
  wire [31:0]  pipe2_nonce_wire;

  sha256_pipeline u_sha2(
      .clk(clk),
      .rst(1'b0),
      .en(en2),
      .w(w2_reg),
      .a_init(a2_init),
      .b_init(b2_init),
      .c_init(c2_init),
      .d_init(d2_init),
      .e_init(e2_init),
      .f_init(f2_init),
      .g_init(g2_init),
      .h_init(h2_init),
      .version(pipe2_version_reg),
      .prev_block_hash(pipe2_prev_block_hash_reg),
      .merkle_root(pipe2_merkle_root_reg),
      .timestamp(pipe2_timestamp_reg),
      .bits(pipe2_bits_reg),
      .nonce(pipe2_nonce_reg),
      .final_digest(int_hash2_wire),
      .H(H2_bus),
      .version_out(pipe2_version_wire),
      .prev_block_hash_out(pipe2_prev_block_hash_wire),
      .merkle_root_out(pipe2_merkle_root_wire),
      .timestamp_out(pipe2_timestamp_wire),
      .bits_out(pipe2_bits_wire),
      .nonce_out(pipe2_nonce_wire)
  );

  reg [31:0]  pad2_version_reg;
  reg [255:0] pad2_prev_block_hash_reg;
  reg [255:0] pad2_merkle_root_reg;
  reg [31:0]  pad2_timestamp_reg;
  reg [31:0]  pad2_bits_reg;
  reg [31:0]  pad2_nonce_reg;

  reg  [255:0] int_hash2_reg;
  wire [511:0] padded_data_wire2;
  reg  [511:0] padded_data_reg2;

  wire [31:0]  pad2_version_wire;
  wire [255:0] pad2_prev_block_hash_wire;
  wire [255:0] pad2_merkle_root_wire;
  wire [31:0]  pad2_timestamp_wire;
  wire [31:0]  pad2_bits_wire;
  wire [31:0]  pad2_nonce_wire;

  second_weight_padder u_pad2(
      .clk(clk),
      .en(ctrl[131]),
      .version(pad2_version_reg),
      .prev_block_hash(pad2_prev_block_hash_reg),
      .merkle_root(pad2_merkle_root_reg),
      .timestamp(pad2_timestamp_reg),
      .bits(pad2_bits_reg),
      .nonce(pad2_nonce_reg),
      .input_data(int_hash2_reg),
      .padded_data(padded_data_wire2),
      .version_out(pad2_version_wire),
      .prev_block_hash_out(pad2_prev_block_hash_wire),
      .merkle_root_out(pad2_merkle_root_wire),
      .timestamp_out(pad2_timestamp_wire),
      .bits_out(pad2_bits_wire),
      .nonce_out(pad2_nonce_wire)
  );

  reg [31:0]  sched3_version_reg;
  reg [255:0] sched3_prev_block_hash_reg;
  reg [255:0] sched3_merkle_root_reg;
  reg [31:0]  sched3_timestamp_reg;
  reg [31:0]  sched3_bits_reg;
  reg [31:0]  sched3_nonce_reg;

  wire [2047:0] w3_bus;
  wire [31:0] a2_wire;
  wire [31:0] b2_wire;
  wire [31:0] c2_wire;
  wire [31:0] d2_wire;
  wire [31:0] e2_wire;
  wire [31:0] f2_wire;
  wire [31:0] g2_wire;
  wire [31:0] h2_wire_in;
  wire [31:0]  sched3_version_wire;
  wire [255:0] sched3_prev_block_hash_wire;
  wire [255:0] sched3_merkle_root_wire;
  wire [31:0]  sched3_timestamp_wire;
  wire [31:0]  sched3_bits_wire;
  wire [31:0]  sched3_nonce_wire;

  message_schedule u_sched3(
      .clk(clk),
      .rst(1'b0),
      .en(ctrl[132]),
      .block(padded_data_reg2),
      .version(sched3_version_reg),
      .prev_block_hash(sched3_prev_block_hash_reg),
      .merkle_root(sched3_merkle_root_reg),
      .timestamp(sched3_timestamp_reg),
      .bits(sched3_bits_reg),
      .nonce(sched3_nonce_reg),
      .w(w3_bus),
      .a(a2_wire),
      .b(b2_wire),
      .c(c2_wire),
      .d(d2_wire),
      .e(e2_wire),
      .f(f2_wire),
      .g(g2_wire),
      .h(h2_wire_in),
      .version_out(sched3_version_wire),
      .prev_block_hash_out(sched3_prev_block_hash_wire),
      .merkle_root_out(sched3_merkle_root_wire),
      .timestamp_out(sched3_timestamp_wire),
      .bits_out(sched3_bits_wire),
      .nonce_out(sched3_nonce_wire)
  );

  reg [2047:0] w3_reg;
  reg [31:0]  a2_reg;
  reg [31:0]  b2_reg;
  reg [31:0]  c2_reg;
  reg [31:0]  d2_reg;
  reg [31:0]  e2_reg;
  reg [31:0]  f2_reg;
  reg [31:0]  g2_reg;
  reg [31:0]  h2_reg;

  reg [31:0]  pipe3_version_reg;
  reg [255:0] pipe3_prev_block_hash_reg;
  reg [255:0] pipe3_merkle_root_reg;
  reg [31:0]  pipe3_timestamp_reg;
  reg [31:0]  pipe3_bits_reg;
  reg [31:0]  pipe3_nonce_reg;

  wire [255:0] hash_wire;
  wire [255:0] H3_bus;
  wire [31:0]  pipe3_version_wire;
  wire [255:0] pipe3_prev_block_hash_wire;
  wire [255:0] pipe3_merkle_root_wire;
  wire [31:0]  pipe3_timestamp_wire;
  wire [31:0]  pipe3_bits_wire;
  wire [31:0]  pipe3_nonce_wire;

  sha256_pipeline u_sha3(
      .clk(clk),
      .rst(1'b0),
      .en(en3),
      .w(w3_reg),
      .a_init(a2_reg),
      .b_init(b2_reg),
      .c_init(c2_reg),
      .d_init(d2_reg),
      .e_init(e2_reg),
      .f_init(f2_reg),
      .g_init(g2_reg),
      .h_init(h2_reg),
      .version(pipe3_version_reg),
      .prev_block_hash(pipe3_prev_block_hash_reg),
      .merkle_root(pipe3_merkle_root_reg),
      .timestamp(pipe3_timestamp_reg),
      .bits(pipe3_bits_reg),
      .nonce(pipe3_nonce_reg),
      .final_digest(hash_wire),
      .H(H3_bus),
      .version_out(pipe3_version_wire),
      .prev_block_hash_out(pipe3_prev_block_hash_wire),
      .merkle_root_out(pipe3_merkle_root_wire),
      .timestamp_out(pipe3_timestamp_wire),
      .bits_out(pipe3_bits_wire),
      .nonce_out(pipe3_nonce_wire)
  );

  wire [255:0] hash_reg_wire;
  assign hash_reg_wire = hash_wire;

  wire valid_w;
  wire upload_w;
  wire [31:0] out_nonce_w;

  sha256_target_checker u_check(
      .clk(clk),
      .hash_value(hash_reg_wire),
      .input_nonce(nonce_wire),
      .target(target),
      .en(ctrl[197]),
      .version(pipe3_version_wire),
      .prev_block_hash(pipe3_prev_block_hash_wire),
      .merkle_root(pipe3_merkle_root_wire),
      .timestamp(pipe3_timestamp_wire),
      .bits(pipe3_bits_wire),
      .nonce(pipe3_nonce_wire),
      .valid(valid_w),
      .matched_hash(hash),
      .output_nonce(out_nonce_w),
      .upload(upload_w),
      .version_out(bit_version_out),
      .prev_block_hash_out(bit_prev_block_hash_out),
      .merkle_root_out(bit_merkle_root_out),
      .timestamp_out(bit_timestamp_out),
      .bits_out(bit_bits_out),
      .nonce_out(bit_nonce_out)
  );

  assign valid = valid_w;
  assign upload = upload_w;

  control_unit u_ctrl(
      .clk(clk),
      .valid(valid_w),
      .ctrl(ctrl)
  );

  always @(posedge clk)
  begin
      pad1_version_reg <= version;
      pad1_prev_block_hash_reg <= prev_block_hash;
      pad1_merkle_root_reg <= merkle_root;
      pad1_timestamp_reg <= timestamp;
      pad1_bits_reg <= bits;
      nonce_reg <= nonce_wire;
      padded_data_reg1 <= padded_data_wire1;
      first_block_reg <= first_block;
      sched1_version_reg <= pad1_version_wire;
      sched1_prev_block_hash_reg <= pad1_prev_block_hash_wire;
      sched1_merkle_root_reg <= pad1_merkle_root_wire;
      sched1_timestamp_reg <= pad1_timestamp_wire;
      sched1_bits_reg <= pad1_bits_wire;
      sched1_nonce_reg <= pad1_nonce_wire;
      w1_reg <= w1_bus;
      a_reg <= a_wire;
      b_reg <= b_wire;
      c_reg <= c_wire;
      d_reg <= d_wire;
      e_reg <= e_wire;
      f_reg <= f_wire;
      g_reg <= g_wire;
      h_reg <= h_wire;
      pipe1_version_reg <= sched1_version_wire;
      pipe1_prev_block_hash_reg <= sched1_prev_block_hash_wire;
      pipe1_merkle_root_reg <= sched1_merkle_root_wire;
      pipe1_timestamp_reg <= sched1_timestamp_wire;
      pipe1_bits_reg <= sched1_bits_wire;
      pipe1_nonce_reg <= sched1_nonce_wire;
      sched2_version_reg <= pipe1_version_wire;
      sched2_prev_block_hash_reg <= pipe1_prev_block_hash_wire;
      sched2_merkle_root_reg <= pipe1_merkle_root_wire;
      sched2_timestamp_reg <= pipe1_timestamp_wire;
      sched2_bits_reg <= pipe1_bits_wire;
      sched2_nonce_reg <= pipe1_nonce_wire;
      w2_reg <= w2_bus;
      a2_init <= H1_bus[255:224];
      b2_init <= H1_bus[223:192];
      c2_init <= H1_bus[191:160];
      d2_init <= H1_bus[159:128];
      e2_init <= H1_bus[127:96];
      f2_init <= H1_bus[95:64];
      g2_init <= H1_bus[63:32];
      h2_init <= H1_bus[31:0];
      pipe2_version_reg <= pipe1_version_wire;
      pipe2_prev_block_hash_reg <= pipe1_prev_block_hash_wire;
      pipe2_merkle_root_reg <= pipe1_merkle_root_wire;
      pipe2_timestamp_reg <= pipe1_timestamp_wire;
      pipe2_bits_reg <= pipe1_bits_wire;
      pipe2_nonce_reg <= pipe1_nonce_wire;
      int_hash2_reg <= int_hash2_wire;
      pad2_version_reg <= pipe2_version_wire;
      pad2_prev_block_hash_reg <= pipe2_prev_block_hash_wire;
      pad2_merkle_root_reg <= pipe2_merkle_root_wire;
      pad2_timestamp_reg <= pipe2_timestamp_wire;
      pad2_bits_reg <= pipe2_bits_wire;
      pad2_nonce_reg <= pipe2_nonce_wire;
      padded_data_reg2 <= padded_data_wire2;
      sched3_version_reg <= pad2_version_wire;
      sched3_prev_block_hash_reg <= pad2_prev_block_hash_wire;
      sched3_merkle_root_reg <= pad2_merkle_root_wire;
      sched3_timestamp_reg <= pad2_timestamp_wire;
      sched3_bits_reg <= pad2_bits_wire;
      sched3_nonce_reg <= pad2_nonce_wire;
      w3_reg <= w3_bus;
      a2_reg <= a2_wire;
      b2_reg <= b2_wire;
      c2_reg <= c2_wire;
      d2_reg <= d2_wire;
      e2_reg <= e2_wire;
      f2_reg <= f2_wire;
      g2_reg <= g2_wire;
      h2_reg <= h2_wire_in;
      pipe3_version_reg         <= sched3_version_wire;
      pipe3_prev_block_hash_reg <= sched3_prev_block_hash_wire;
      pipe3_merkle_root_reg     <= sched3_merkle_root_wire;
      pipe3_timestamp_reg       <= sched3_timestamp_wire;
      pipe3_bits_reg            <= sched3_bits_wire;
      pipe3_nonce_reg           <= sched3_nonce_wire;
  end

endmodule
