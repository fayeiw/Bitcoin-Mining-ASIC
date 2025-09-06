module sha256_target_checker(
    input clk,
    input [255:0] hash_value,
    input [31:0] input_nonce,
    input [255:0] target,
    input [31:0] version,
    input [255:0] prev_block_hash,
    input [255:0] merkle_root,
    input [31:0] timestamp,
    input [31:0] bits,
    input [31:0] nonce,
    input en,
    output reg valid,
    output reg [255:0] matched_hash,
    output reg upload,
    output reg [31:0] output_nonce,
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
            if (hash_value < target)
            begin
                valid <= 1'b1;
                matched_hash <= hash_value;
                upload <= 1'b0;
                output_nonce <= input_nonce;
                version_out <= version;
                prev_block_hash_out <= prev_block_hash;
                merkle_root_out <= merkle_root;
                timestamp_out <= timestamp;
                bits_out <= bits;
                nonce_out <= nonce;
            end
            else
            begin
                valid <= 1'b0;
                matched_hash <= 256'b0;
                output_nonce <= 32'b0;
                if (input_nonce == 32'd4294967295)
                begin
                    upload <= 1'b1;
                end
                else
                begin
                    upload <= 1'b0;
                end
                version_out <= 32'b0;
                prev_block_hash_out <= 256'b0;
                merkle_root_out <= 256'b0;
                timestamp_out <= 32'b0;
                bits_out <= 32'b0;
                nonce_out <= 32'b0;
            end
        end
        else
        begin
            valid <= 1'b0;
            matched_hash <= 256'b0;
            output_nonce <= 32'b0;
            upload <= 1'b0;
        end
    end
endmodule
