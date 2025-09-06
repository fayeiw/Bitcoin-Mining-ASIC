module sha256_round #(
    parameter INDEX = 0
)(
    input clk,
    input en,
    input [2047:0] w,    
    input [31:0] a_old,
    input [31:0] b_old,
    input [31:0] c_old,
    input [31:0] d_old,
    input [31:0] e_old,
    input [31:0] f_old,
    input [31:0] g_old,
    input [31:0] h_old,
    input [31:0] a_x,
    input [31:0] b_x,
    input [31:0] c_x,
    input [31:0] d_x,
    input [31:0] e_x,
    input [31:0] f_x,
    input [31:0] g_x,
    input [31:0] h_x,
    input [31:0] version,
    input [255:0] prev_block_hash,
    input [255:0] merkle_root,
    input [31:0] timestamp,
    input [31:0] bits,
    input [31:0] nonce,
    output reg [31:0] a,
    output reg [31:0] b,
    output reg [31:0] c,
    output reg [31:0] d,
    output reg [31:0] e,
    output reg [31:0] f,
    output reg [31:0] g,
    output reg [31:0] h,
    output reg [31:0] a_y,
    output reg [31:0] b_y,
    output reg [31:0] c_y,
    output reg [31:0] d_y,
    output reg [31:0] e_y,
    output reg [31:0] f_y,
    output reg [31:0] g_y,
    output reg [31:0] h_y,
    output reg [31:0] version_out,
    output reg [255:0] prev_block_hash_out,
    output reg [255:0] merkle_root_out,
    output reg [31:0] timestamp_out,
    output reg [31:0] bits_out,
    output reg [31:0] nonce_out
);

wire [31:0] k_value;
wire [31:0] p, q;
wire [31:0] ch, maj;
wire [31:0] t1, t2;

// select correct word from flattened w bus
wire [31:0] w_index;
assign w_index = w[2047 - (INDEX*32) -: 32];

sha256_k_rom rom (.addr(INDEX), .k_val(k_value));
e0 e_0 (.x(a_old), .out(p));
e1 e_1 (.x(e_old), .out(q));

assign ch  = (e_old & f_old) ^ (~e_old & g_old);
assign maj = (a_old & b_old) ^ (a_old & c_old) ^ (b_old & c_old);
assign t1  = h_old + q + ch + k_value + w_index;
assign t2  = p + maj;

always @(posedge clk)
begin
    if (en)
    begin
        h <= g_old;
        g <= f_old;
        f <= e_old;
        e <= d_old + t1;
        d <= c_old;
        c <= b_old;
        b <= a_old;
        a <= t1 + t2;

        version_out <= version;
        prev_block_hash_out <= prev_block_hash;
        merkle_root_out <= merkle_root;
        timestamp_out <= timestamp;
        bits_out <= bits;
        nonce_out <= nonce;

        a_y <= a_x;
        b_y <= b_x;
        c_y <= c_x;
        d_y <= d_x;
        e_y <= e_x;
        f_y <= f_x;
        g_y <= g_x;
        h_y <= h_x;
    end
end

endmodule

module e0(x, out);
    input [31:0] x;
    output [31:0] out;

    wire [31:0] a1;
    wire [31:0] a2;
    wire [31:0] a3;

    assign a1 = {x[1:0], x[31:2]};
    assign a2 = {x[12:0], x[31:13]};
    assign a3 = {x[21:0], x[31:22]};

    assign out = a1 ^ a2 ^ a3;
endmodule

module e1(x, out);
    input [31:0] x;
    output [31:0] out;

    wire [31:0] a1;
    wire [31:0] a2;
    wire [31:0] a3;

    assign a1 = {x[5:0], x[31:6]};
    assign a2 = {x[10:0], x[31:11]};
    assign a3 = {x[24:0], x[31:25]};

    assign out = a1 ^ a2 ^ a3;
endmodule
