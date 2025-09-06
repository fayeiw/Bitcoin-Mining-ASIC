module nonce_generator(
    input clk,
    input en,
    input reset,
    output [31:0] nonce
);

reg [31:0] count;

always @(posedge clk)
begin
    if (reset)
    begin
        count <= 32'b0;
    end
    else
    begin
        if (en)
        begin
            count <= count + 32'b1;
        end
    end
end

assign nonce = count;

endmodule
