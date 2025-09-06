module weight_padder(
    input clk,
    input en,
    input [31:0] version,
    input [255:0] prev_block_hash,
    input [255:0] merkle_root,
    input [31:0] timestamp,
    input [31:0] bits,
    input [31:0] nonce,
    output reg [1023:0] padded_data,
    output reg [31:0] version_out,
    output reg [255:0] prev_block_hash_out,
    output reg [255:0] merkle_root_out,
    output reg [31:0] timestamp_out,
    output reg [31:0] bits_out,
    output reg [31:0] nonce_out
);

always @(posedge clk)
begin
    if (en)
    begin
        padded_data <= {version, prev_block_hash, merkle_root, timestamp, bits, nonce, 8'b10000000, 312'b0, 64'd640};
        version_out <= version;
        prev_block_hash_out <= prev_block_hash;
        merkle_root_out <= merkle_root;
        timestamp_out <= timestamp;
        bits_out <= bits;
        nonce_out <= nonce;
    end
end

endmodule
