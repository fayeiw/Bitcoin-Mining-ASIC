module sha256_k_rom (addr, k_val);
    input  wire [31:0] addr;
    output reg  [31:0] k_val;

always @(*) 
begin
    case (addr)
        32'd0:  k_val = 32'h428a2f98;
        32'd1:  k_val = 32'h71374491;
        32'd2:  k_val = 32'hb5c0fbcf;
        32'd3:  k_val = 32'he9b5dba5;
        32'd4:  k_val = 32'h3956c25b;
        32'd5:  k_val = 32'h59f111f1;
        32'd6:  k_val = 32'h923f82a4;
        32'd7:  k_val = 32'hab1c5ed5;
        32'd8:  k_val = 32'hd807aa98;
        32'd9:  k_val = 32'h12835b01;
        32'd10: k_val = 32'h243185be;
        32'd11: k_val = 32'h550c7dc3;
        32'd12: k_val = 32'h72be5d74;
        32'd13: k_val = 32'h80deb1fe;
        32'd14: k_val = 32'h9bdc06a7;
        32'd15: k_val = 32'hc19bf174;
        32'd16: k_val = 32'he49b69c1;
        32'd17: k_val = 32'hefbe4786;
        32'd18: k_val = 32'h0fc19dc6;
        32'd19: k_val = 32'h240ca1cc;
        32'd20: k_val = 32'h2de92c6f;
        32'd21: k_val = 32'h4a7484aa;
        32'd22: k_val = 32'h5cb0a9dc;
        32'd23: k_val = 32'h76f988da;
        32'd24: k_val = 32'h983e5152;
        32'd25: k_val = 32'ha831c66d;
        32'd26: k_val = 32'hb00327c8;
        32'd27: k_val = 32'hbf597fc7;
        32'd28: k_val = 32'hc6e00bf3;
        32'd29: k_val = 32'hd5a79147;
        32'd30: k_val = 32'h06ca6351;
        32'd31: k_val = 32'h14292967;
        32'd32: k_val = 32'h27b70a85;
        32'd33: k_val = 32'h2e1b2138;
        32'd34: k_val = 32'h4d2c6dfc;
        32'd35: k_val = 32'h53380d13;
        32'd36: k_val = 32'h650a7354;
        32'd37: k_val = 32'h766a0abb;
        32'd38: k_val = 32'h81c2c92e;
        32'd39: k_val = 32'h92722c85;
        32'd40: k_val = 32'ha2bfe8a1;
        32'd41: k_val = 32'ha81a664b;
        32'd42: k_val = 32'hc24b8b70;
        32'd43: k_val = 32'hc76c51a3;
        32'd44: k_val = 32'hd192e819;
        32'd45: k_val = 32'hd6990624;
        32'd46: k_val = 32'hf40e3585;
        32'd47: k_val = 32'h106aa070;
        32'd48: k_val = 32'h19a4c116;
        32'd49: k_val = 32'h1e376c08;
        32'd50: k_val = 32'h2748774c;
        32'd51: k_val = 32'h34b0bcb5;
        32'd52: k_val = 32'h391c0cb3;
        32'd53: k_val = 32'h4ed8aa4a;
        32'd54: k_val = 32'h5b9cca4f;
        32'd55: k_val = 32'h682e6ff3;
        32'd56: k_val = 32'h748f82ee;
        32'd57: k_val = 32'h78a5636f;
        32'd58: k_val = 32'h84c87814;
        32'd59: k_val = 32'h8cc70208;
        32'd60: k_val = 32'h90befffa;
        32'd61: k_val = 32'ha4506ceb;
        32'd62: k_val = 32'hbef9a3f7;
        32'd63: k_val = 32'hc67178f2;
        default: k_val = 32'h00000000;
    endcase
end

endmodule
