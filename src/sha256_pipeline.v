module sha256_pipeline (
    input  wire        clk,
    input  wire        rst,
    input  wire [63:0] en,
    input  wire [2047:0] w,
    input  wire [31:0] a_init,
    input  wire [31:0] b_init,
    input  wire [31:0] c_init,
    input  wire [31:0] d_init,
    input  wire [31:0] e_init,
    input  wire [31:0] f_init,
    input  wire [31:0] g_init,
    input  wire [31:0] h_init,
    input  wire [31:0] version,
    input  wire [255:0] prev_block_hash,
    input  wire [255:0] merkle_root,
    input  wire [31:0] timestamp,
    input  wire [31:0] bits,
    input  wire [31:0] nonce,
    output wire [255:0] final_digest,
    output wire [255:0] H,
    output wire [31:0]  version_out,
    output wire [255:0] prev_block_hash_out,
    output wire [255:0] merkle_root_out,
    output wire [31:0]  timestamp_out,
    output wire [31:0]  bits_out,
    output wire [31:0]  nonce_out
);

    // 64 stages × 32 bits each = 2048-bit buses
    wire [2047:0] a_bus, b_bus, c_bus, d_bus, e_bus, f_bus, g_bus, h_bus;
    wire [2047:0] ax_bus, bx_bus, cx_bus, dx_bus, ex_bus, fx_bus, gx_bus, hx_bus;

    // 64 stages × {version,timestamp,bits,nonce} = 32b each
    wire [2047:0] version_bus, timestamp_bus, bits_bus, nonce_bus;

    // 64 stages × {prev_block_hash, merkle_root} = 256b each
    wire [16383:0] prev_block_hash_bus, merkle_root_bus;

    genvar i;
    generate
        for (i = 0; i < 64; i = i + 1) begin : GEN_ROUND
            localparam integer HI    = 2047 - (i*32);
            localparam integer LO    = HI - 31;
            localparam integer PH_HI = 16383 - (i*256);
            localparam integer PH_LO = PH_HI - 255;

            wire [31:0] a_old_i, b_old_i, c_old_i, d_old_i, e_old_i, f_old_i, g_old_i, h_old_i;
            wire [31:0] ax_in_i, bx_in_i, cx_in_i, dx_in_i, ex_in_i, fx_in_i, gx_in_i, hx_in_i;

            wire [31:0]  ver_in_i, ts_in_i, bits_in_i, nonce_in_i;
            wire [255:0] pbh_in_i, mrk_in_i;

            if (i == 0) begin : FIRST
                assign a_old_i = a_init;
                assign b_old_i = b_init;
                assign c_old_i = c_init;
                assign d_old_i = d_init;
                assign e_old_i = e_init;
                assign f_old_i = f_init;
                assign g_old_i = g_init;
                assign h_old_i = h_init;

                assign ax_in_i = a_init;
                assign bx_in_i = b_init;
                assign cx_in_i = c_init;
                assign dx_in_i = d_init;
                assign ex_in_i = e_init;
                assign fx_in_i = f_init;
                assign gx_in_i = g_init;
                assign hx_in_i = h_init;

                assign ver_in_i   = version;
                assign pbh_in_i   = prev_block_hash;
                assign mrk_in_i   = merkle_root;
                assign ts_in_i    = timestamp;
                assign bits_in_i  = bits;
                assign nonce_in_i = nonce;
            end else begin : CHAIN
                assign a_old_i = a_bus[HI+32:LO+32];
                assign b_old_i = b_bus[HI+32:LO+32];
                assign c_old_i = c_bus[HI+32:LO+32];
                assign d_old_i = d_bus[HI+32:LO+32];
                assign e_old_i = e_bus[HI+32:LO+32];
                assign f_old_i = f_bus[HI+32:LO+32];
                assign g_old_i = g_bus[HI+32:LO+32];
                assign h_old_i = h_bus[HI+32:LO+32];

                assign ax_in_i = ax_bus[HI+32:LO+32];
                assign bx_in_i = bx_bus[HI+32:LO+32];
                assign cx_in_i = cx_bus[HI+32:LO+32];
                assign dx_in_i = dx_bus[HI+32:LO+32];
                assign ex_in_i = ex_bus[HI+32:LO+32];
                assign fx_in_i = fx_bus[HI+32:LO+32];
                assign gx_in_i = gx_bus[HI+32:LO+32];
                assign hx_in_i = hx_bus[HI+32:LO+32];

                assign ver_in_i   = version_bus[HI+32:LO+32];
                assign pbh_in_i   = prev_block_hash_bus[PH_HI+256:PH_LO+256];
                assign mrk_in_i   = merkle_root_bus[PH_HI+256:PH_LO+256];
                assign ts_in_i    = timestamp_bus[HI+32:LO+32];
                assign bits_in_i  = bits_bus[HI+32:LO+32];
                assign nonce_in_i = nonce_bus[HI+32:LO+32];
            end

            wire [31:0] a_o, b_o, c_o, d_o, e_o, f_o, g_o, h_o;
            wire [31:0] ax_o, bx_o, cx_o, dx_o, ex_o, fx_o, gx_o, hx_o;

            wire [31:0]  ver_o, ts_o, bits_o, nonce_o;
            wire [255:0] pbh_o, mrk_o;

            sha256_round #(.INDEX(i)) round_inst (
                .clk(clk),
                .en(en[i]),
                .w(w),                      
                .a_old(a_old_i),
                .b_old(b_old_i),
                .c_old(c_old_i),
                .d_old(d_old_i),
                .e_old(e_old_i),
                .f_old(f_old_i),
                .g_old(g_old_i),
                .h_old(h_old_i),
                .a_x(ax_in_i),
                .b_x(bx_in_i),
                .c_x(cx_in_i),
                .d_x(dx_in_i),
                .e_x(ex_in_i),
                .f_x(fx_in_i),
                .g_x(gx_in_i),
                .h_x(hx_in_i),
                .version(ver_in_i),
                .prev_block_hash(pbh_in_i),
                .merkle_root(mrk_in_i),
                .timestamp(ts_in_i),
                .bits(bits_in_i),
                .nonce(nonce_in_i),
                .a(a_o), .b(b_o), .c(c_o), .d(d_o),
                .e(e_o), .f(f_o), .g(g_o), .h(h_o),
                .a_y(ax_o), .b_y(bx_o), .c_y(cx_o), .d_y(dx_o),
                .e_y(ex_o), .f_y(fx_o), .g_y(gx_o), .h_y(hx_o),
                .version_out(ver_o),
                .prev_block_hash_out(pbh_o),
                .merkle_root_out(mrk_o),
                .timestamp_out(ts_o),
                .bits_out(bits_o),
                .nonce_out(nonce_o)
            );

            assign a_bus[HI:LO] = a_o;
            assign b_bus[HI:LO] = b_o;
            assign c_bus[HI:LO] = c_o;
            assign d_bus[HI:LO] = d_o;
            assign e_bus[HI:LO] = e_o;
            assign f_bus[HI:LO] = f_o;
            assign g_bus[HI:LO] = g_o;
            assign h_bus[HI:LO] = h_o;

            assign ax_bus[HI:LO] = ax_o;
            assign bx_bus[HI:LO] = bx_o;
            assign cx_bus[HI:LO] = cx_o;
            assign dx_bus[HI:LO] = dx_o;
            assign ex_bus[HI:LO] = ex_o;
            assign fx_bus[HI:LO] = fx_o;
            assign gx_bus[HI:LO] = gx_o;
            assign hx_bus[HI:LO] = hx_o;

            assign version_bus[HI:LO] = ver_o;
            assign prev_block_hash_bus[PH_HI:PH_LO] = pbh_o;
            assign merkle_root_bus[PH_HI:PH_LO]     = mrk_o;
            assign timestamp_bus[HI:LO] = ts_o;
            assign bits_bus[HI:LO]      = bits_o;
            assign nonce_bus[HI:LO]     = nonce_o;
        end
    endgenerate

    wire [31:0] a_last  = a_bus[31:0];
    wire [31:0] b_last  = b_bus[31:0];
    wire [31:0] c_last  = c_bus[31:0];
    wire [31:0] d_last  = d_bus[31:0];
    wire [31:0] e_last  = e_bus[31:0];
    wire [31:0] f_last  = f_bus[31:0];
    wire [31:0] g_last  = g_bus[31:0];
    wire [31:0] h_last  = h_bus[31:0];

    wire [31:0] ax_last = ax_bus[31:0];
    wire [31:0] bx_last = bx_bus[31:0];
    wire [31:0] cx_last = cx_bus[31:0];
    wire [31:0] dx_last = dx_bus[31:0];
    wire [31:0] ex_last = ex_bus[31:0];
    wire [31:0] fx_last = fx_bus[31:0];
    wire [31:0] gx_last = gx_bus[31:0];
    wire [31:0] hx_last = hx_bus[31:0];

    wire [31:0] H0 = a_last + ax_last;
    wire [31:0] H1 = b_last + bx_last;
    wire [31:0] H2 = c_last + cx_last;
    wire [31:0] H3 = d_last + dx_last;
    wire [31:0] H4 = e_last + ex_last;
    wire [31:0] H5 = f_last + fx_last;
    wire [31:0] H6 = g_last + gx_last;
    wire [31:0] H7 = h_last + hx_last;

    assign H = {H0, H1, H2, H3, H4, H5, H6, H7};
    assign final_digest = H;

    assign version_out         = version_bus[31:0];
    assign prev_block_hash_out = prev_block_hash_bus[255:0];
    assign merkle_root_out     = merkle_root_bus[255:0];
    assign timestamp_out       = timestamp_bus[31:0];
    assign bits_out            = bits_bus[31:0];
    assign nonce_out           = nonce_bus[31:0];

endmodule
