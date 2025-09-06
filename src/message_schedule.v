module message_schedule(
    input clk,
    input rst,
    input en,
    input [31:0] version,
    input [255:0] prev_block_hash,
    input [255:0] merkle_root,
    input [31:0] timestamp,
    input [31:0] bits,
    input [31:0] nonce,
    input [511:0] block,
    output reg [2047:0] w,
    output reg [31:0] a, b, c, d, e, f, g, h,
    output reg [31:0] version_out,
    output reg [255:0] prev_block_hash_out,
    output reg [255:0] merkle_root_out,
    output reg [31:0] timestamp_out,
    output reg [31:0] bits_out,
    output reg [31:0] nonce_out
);

wire [31:0] atmp0,  atmp1,  atmp2,  atmp3,  atmp4,  atmp5,  atmp6,  atmp7;
wire [31:0] atmp8,  atmp9,  atmp10, atmp11, atmp12, atmp13, atmp14, atmp15;
wire [31:0] atmp16, atmp17, atmp18, atmp19, atmp20, atmp21, atmp22, atmp23;
wire [31:0] atmp24, atmp25, atmp26, atmp27, atmp28, atmp29, atmp30, atmp31;
wire [31:0] atmp32, atmp33, atmp34, atmp35, atmp36, atmp37, atmp38, atmp39;
wire [31:0] atmp40, atmp41, atmp42, atmp43, atmp44, atmp45, atmp46, atmp47;

wire [31:0] btmp0,  btmp1,  btmp2,  btmp3,  btmp4,  btmp5,  btmp6,  btmp7;
wire [31:0] btmp8,  btmp9,  btmp10, btmp11, btmp12, btmp13, btmp14, btmp15;
wire [31:0] btmp16, btmp17, btmp18, btmp19, btmp20, btmp21, btmp22, btmp23;
wire [31:0] btmp24, btmp25, btmp26, btmp27, btmp28, btmp29, btmp30, btmp31;
wire [31:0] btmp32, btmp33, btmp34, btmp35, btmp36, btmp37, btmp38, btmp39;
wire [31:0] btmp40, btmp41, btmp42, btmp43, btmp44, btmp45, btmp46, btmp47;

wire [31:0] wc0,  wc1,  wc2,  wc3,  wc4,  wc5,  wc6,  wc7;
wire [31:0] wc8,  wc9,  wc10, wc11, wc12, wc13, wc14, wc15;
wire [31:0] wc16, wc17, wc18, wc19, wc20, wc21, wc22, wc23;
wire [31:0] wc24, wc25, wc26, wc27, wc28, wc29, wc30, wc31;
wire [31:0] wc32, wc33, wc34, wc35, wc36, wc37, wc38, wc39;
wire [31:0] wc40, wc41, wc42, wc43, wc44, wc45, wc46, wc47;
wire [31:0] wc48, wc49, wc50, wc51, wc52, wc53, wc54, wc55;
wire [31:0] wc56, wc57, wc58, wc59, wc60, wc61, wc62, wc63;

s0 s0_0  (.w(wc1),  .s(atmp0));   s1 s1_0  (.w(wc14), .s(btmp0));
s0 s0_1  (.w(wc2),  .s(atmp1));   s1 s1_1  (.w(wc15), .s(btmp1));
s0 s0_2  (.w(wc3),  .s(atmp2));   s1 s1_2  (.w(wc16), .s(btmp2));
s0 s0_3  (.w(wc4),  .s(atmp3));   s1 s1_3  (.w(wc17), .s(btmp3));
s0 s0_4  (.w(wc5),  .s(atmp4));   s1 s1_4  (.w(wc18), .s(btmp4));
s0 s0_5  (.w(wc6),  .s(atmp5));   s1 s1_5  (.w(wc19), .s(btmp5));
s0 s0_6  (.w(wc7),  .s(atmp6));   s1 s1_6  (.w(wc20), .s(btmp6));
s0 s0_7  (.w(wc8),  .s(atmp7));   s1 s1_7  (.w(wc21), .s(btmp7));
s0 s0_8  (.w(wc9),  .s(atmp8));   s1 s1_8  (.w(wc22), .s(btmp8));
s0 s0_9  (.w(wc10), .s(atmp9));   s1 s1_9  (.w(wc23), .s(btmp9));
s0 s0_10 (.w(wc11), .s(atmp10));  s1 s1_10 (.w(wc24), .s(btmp10));
s0 s0_11 (.w(wc12), .s(atmp11));  s1 s1_11 (.w(wc25), .s(btmp11));
s0 s0_12 (.w(wc13), .s(atmp12));  s1 s1_12 (.w(wc26), .s(btmp12));
s0 s0_13 (.w(wc14), .s(atmp13));  s1 s1_13 (.w(wc27), .s(btmp13));
s0 s0_14 (.w(wc15), .s(atmp14));  s1 s1_14 (.w(wc28), .s(btmp14));
s0 s0_15 (.w(wc16), .s(atmp15));  s1 s1_15 (.w(wc29), .s(btmp15));
s0 s0_16 (.w(wc17), .s(atmp16));  s1 s1_16 (.w(wc30), .s(btmp16));
s0 s0_17 (.w(wc18), .s(atmp17));  s1 s1_17 (.w(wc31), .s(btmp17));
s0 s0_18 (.w(wc19), .s(atmp18));  s1 s1_18 (.w(wc32), .s(btmp18));
s0 s0_19 (.w(wc20), .s(atmp19));  s1 s1_19 (.w(wc33), .s(btmp19));
s0 s0_20 (.w(wc21), .s(atmp20));  s1 s1_20 (.w(wc34), .s(btmp20));
s0 s0_21 (.w(wc22), .s(atmp21));  s1 s1_21 (.w(wc35), .s(btmp21));
s0 s0_22 (.w(wc23), .s(atmp22));  s1 s1_22 (.w(wc36), .s(btmp22));
s0 s0_23 (.w(wc24), .s(atmp23));  s1 s1_23 (.w(wc37), .s(btmp23));
s0 s0_24 (.w(wc25), .s(atmp24));  s1 s1_24 (.w(wc38), .s(btmp24));
s0 s0_25 (.w(wc26), .s(atmp25));  s1 s1_25 (.w(wc39), .s(btmp25));
s0 s0_26 (.w(wc27), .s(atmp26));  s1 s1_26 (.w(wc40), .s(btmp26));
s0 s0_27 (.w(wc28), .s(atmp27));  s1 s1_27 (.w(wc41), .s(btmp27));
s0 s0_28 (.w(wc29), .s(atmp28));  s1 s1_28 (.w(wc42), .s(btmp28));
s0 s0_29 (.w(wc30), .s(atmp29));  s1 s1_29 (.w(wc43), .s(btmp29));
s0 s0_30 (.w(wc31), .s(atmp30));  s1 s1_30 (.w(wc44), .s(btmp30));
s0 s0_31 (.w(wc32), .s(atmp31));  s1 s1_31 (.w(wc45), .s(btmp31));
s0 s0_32 (.w(wc33), .s(atmp32));  s1 s1_32 (.w(wc46), .s(btmp32));
s0 s0_33 (.w(wc34), .s(atmp33));  s1 s1_33 (.w(wc47), .s(btmp33));
s0 s0_34 (.w(wc35), .s(atmp34));  s1 s1_34 (.w(wc48), .s(btmp34));
s0 s0_35 (.w(wc36), .s(atmp35));  s1 s1_35 (.w(wc49), .s(btmp35));
s0 s0_36 (.w(wc37), .s(atmp36));  s1 s1_36 (.w(wc50), .s(btmp36));
s0 s0_37 (.w(wc38), .s(atmp37));  s1 s1_37 (.w(wc51), .s(btmp37));
s0 s0_38 (.w(wc39), .s(atmp38));  s1 s1_38 (.w(wc52), .s(btmp38));
s0 s0_39 (.w(wc40), .s(atmp39));  s1 s1_39 (.w(wc53), .s(btmp39));
s0 s0_40 (.w(wc41), .s(atmp40));  s1 s1_40 (.w(wc54), .s(btmp40));
s0 s0_41 (.w(wc42), .s(atmp41));  s1 s1_41 (.w(wc55), .s(btmp41));
s0 s0_42 (.w(wc43), .s(atmp42));  s1 s1_42 (.w(wc56), .s(btmp42));
s0 s0_43 (.w(wc44), .s(atmp43));  s1 s1_43 (.w(wc57), .s(btmp43));
s0 s0_44 (.w(wc45), .s(atmp44));  s1 s1_44 (.w(wc58), .s(btmp44));
s0 s0_45 (.w(wc46), .s(atmp45));  s1 s1_45 (.w(wc59), .s(btmp45));
s0 s0_46 (.w(wc47), .s(atmp46));  s1 s1_46 (.w(wc60), .s(btmp46));
s0 s0_47 (.w(wc48), .s(atmp47));  s1 s1_47 (.w(wc61), .s(btmp47));

assign wc0  = block[511:480];
assign wc1  = block[479:448];
assign wc2  = block[447:416];
assign wc3  = block[415:384];
assign wc4  = block[383:352];
assign wc5  = block[351:320];
assign wc6  = block[319:288];
assign wc7  = block[287:256];
assign wc8  = block[255:224];
assign wc9  = block[223:192];
assign wc10 = block[191:160];
assign wc11 = block[159:128];
assign wc12 = block[127:96];
assign wc13 = block[95:64];
assign wc14 = block[63:32];
assign wc15 = block[31:0];
assign wc16 = btmp0  + wc9  + atmp0  + wc0;
assign wc17 = btmp1  + wc10 + atmp1  + wc1;
assign wc18 = btmp2  + wc11 + atmp2  + wc2;
assign wc19 = btmp3  + wc12 + atmp3  + wc3;
assign wc20 = btmp4  + wc13 + atmp4  + wc4;
assign wc21 = btmp5  + wc14 + atmp5  + wc5;
assign wc22 = btmp6  + wc15 + atmp6  + wc6;
assign wc23 = btmp7  + wc16 + atmp7  + wc7;
assign wc24 = btmp8  + wc17 + atmp8  + wc8;
assign wc25 = btmp9  + wc18 + atmp9  + wc9;
assign wc26 = btmp10 + wc19 + atmp10 + wc10;
assign wc27 = btmp11 + wc20 + atmp11 + wc11;
assign wc28 = btmp12 + wc21 + atmp12 + wc12;
assign wc29 = btmp13 + wc22 + atmp13 + wc13;
assign wc30 = btmp14 + wc23 + atmp14 + wc14;
assign wc31 = btmp15 + wc24 + atmp15 + wc15;
assign wc32 = btmp16 + wc25 + atmp16 + wc16;
assign wc33 = btmp17 + wc26 + atmp17 + wc17;
assign wc34 = btmp18 + wc27 + atmp18 + wc18;
assign wc35 = btmp19 + wc28 + atmp19 + wc19;
assign wc36 = btmp20 + wc29 + atmp20 + wc20;
assign wc37 = btmp21 + wc30 + atmp21 + wc21;
assign wc38 = btmp22 + wc31 + atmp22 + wc22;
assign wc39 = btmp23 + wc32 + atmp23 + wc23;
assign wc40 = btmp24 + wc33 + atmp24 + wc24;
assign wc41 = btmp25 + wc34 + atmp25 + wc25;
assign wc42 = btmp26 + wc35 + atmp26 + wc26;
assign wc43 = btmp27 + wc36 + atmp27 + wc27;
assign wc44 = btmp28 + wc37 + atmp28 + wc28;
assign wc45 = btmp29 + wc38 + atmp29 + wc29;
assign wc46 = btmp30 + wc39 + atmp30 + wc30;
assign wc47 = btmp31 + wc40 + atmp31 + wc31;
assign wc48 = btmp32 + wc41 + atmp32 + wc32;
assign wc49 = btmp33 + wc42 + atmp33 + wc33;
assign wc50 = btmp34 + wc43 + atmp34 + wc34;
assign wc51 = btmp35 + wc44 + atmp35 + wc35;
assign wc52 = btmp36 + wc45 + atmp36 + wc36;
assign wc53 = btmp37 + wc46 + atmp37 + wc37;
assign wc54 = btmp38 + wc47 + atmp38 + wc38;
assign wc55 = btmp39 + wc48 + atmp39 + wc39;
assign wc56 = btmp40 + wc49 + atmp40 + wc40;
assign wc57 = btmp41 + wc50 + atmp41 + wc41;
assign wc58 = btmp42 + wc51 + atmp42 + wc42;
assign wc59 = btmp43 + wc52 + atmp43 + wc43;
assign wc60 = btmp44 + wc53 + atmp44 + wc44;
assign wc61 = btmp45 + wc54 + atmp45 + wc45;
assign wc62 = btmp46 + wc55 + atmp46 + wc46;
assign wc63 = btmp47 + wc56 + atmp47 + wc47;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        w <= {2048{1'b0}};
        a <= 32'b0;
        b <= 32'b0;
        c <= 32'b0;
        d <= 32'b0;
        e <= 32'b0;
        f <= 32'b0;
        g <= 32'b0;
        h <= 32'b0;
        version_out <= 32'b0;
        prev_block_hash_out <= 256'b0;
        merkle_root_out <= 256'b0;
        timestamp_out <= 32'b0;
        bits_out <= 32'b0;
        nonce_out <= 32'b0;
    end
    else
    if (en)
    begin
        w <= {
            wc0, wc1, wc2, wc3, wc4, wc5, wc6, wc7,
            wc8, wc9, wc10, wc11, wc12, wc13, wc14, wc15,
            wc16, wc17, wc18, wc19, wc20, wc21, wc22, wc23,
            wc24, wc25, wc26, wc27, wc28, wc29, wc30, wc31,
            wc32, wc33, wc34, wc35, wc36, wc37, wc38, wc39,
            wc40, wc41, wc42, wc43, wc44, wc45, wc46, wc47,
            wc48, wc49, wc50, wc51, wc52, wc53, wc54, wc55,
            wc56, wc57, wc58, wc59, wc60, wc61, wc62, wc63
        };
        a <= 32'h6a09e667;
        b <= 32'hbb67ae85;
        c <= 32'h3c6ef372;
        d <= 32'ha54ff53a;
        e <= 32'h510e527f;
        f <= 32'h9b05688c;
        g <= 32'h1f83d9ab;
        h <= 32'h5be0cd19;
        version_out <= version;
        prev_block_hash_out <= prev_block_hash;
        merkle_root_out <= merkle_root;
        timestamp_out <= timestamp;
        bits_out <= bits;
        nonce_out <= nonce;
    end
end

endmodule

module s0(input [31:0] w, output [31:0] s);
    wire [31:0] r7;
    wire [31:0] r18;

    assign r7  = (w >> 7)  | (w << 25);
    assign r18 = (w >> 18) | (w << 14);
    assign s = r7 ^ r18 ^ (w >> 3);
endmodule

module s1(input [31:0] w, output [31:0] s);
    wire [31:0] r17;
    wire [31:0] r19;
    
    assign r17 = (w >> 17) | (w << 15);
    assign r19 = (w >> 19) | (w << 13);
    assign s = r17 ^ r19 ^ (w >> 10);
endmodule
