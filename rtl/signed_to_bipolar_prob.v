`timescale 1ns/1ps
module signed_to_bipolar_prob #(parameter IS_KERNEL=0)(input wire [7:0] value_in,output reg [7:0] probability);
always @(*) begin
 if(IS_KERNEL) begin case(value_in) 8'hFE:probability=8'd0;8'hFF:probability=8'd64;8'h00:probability=8'd128;8'h01:probability=8'd192;8'h02:probability=8'd255;default:probability=8'd128;endcase end
 else probability=value_in;
end
endmodule
