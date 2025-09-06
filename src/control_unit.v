module control_unit (
    input        clk,
    input        valid,         
    output [197:0] ctrl
);
    reg [197:0] count;

    always @(posedge clk) 
    begin
        if (valid) 
        begin
            count <= 198'b1;
        end else 
        begin
            count <= {count[196:0], 1'b0};
        end
    end

    assign ctrl = count;

endmodule