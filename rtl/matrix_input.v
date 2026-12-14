`timescale 1ns/1ps
module matrix_input(input wire clk,rst_n,input wire [23:0] a_row1_in,a_row2_in,a_row3_in,input wire [23:0] b_row1_in,b_row2_in,b_row3_in,output reg [7:0] a11,a12,a13,a21,a22,a23,a31,a32,a33,output reg signed [7:0] b11,b12,b13,b21,b22,b23,b31,b32,b33);
always @(posedge clk or negedge rst_n) begin
 if(!rst_n) begin a11<=0;a12<=0;a13<=0;a21<=0;a22<=0;a23<=0;a31<=0;a32<=0;a33<=0;b11<=0;b12<=0;b13<=0;b21<=0;b22<=0;b23<=0;b31<=0;b32<=0;b33<=0; end
 else begin a11<=a_row1_in[23:16];a12<=a_row1_in[15:8];a13<=a_row1_in[7:0];a21<=a_row2_in[23:16];a22<=a_row2_in[15:8];a23<=a_row2_in[7:0];a31<=a_row3_in[23:16];a32<=a_row3_in[15:8];a33<=a_row3_in[7:0];b11<=b_row1_in[23:16];b12<=b_row1_in[15:8];b13<=b_row1_in[7:0];b21<=b_row2_in[23:16];b22<=b_row2_in[15:8];b23<=b_row2_in[7:0];b31<=b_row3_in[23:16];b32<=b_row3_in[15:8];b33<=b_row3_in[7:0]; end
end
endmodule
