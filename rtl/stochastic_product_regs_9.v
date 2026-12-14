`timescale 1ns/1ps
module stochastic_product_regs_9 #(parameter STREAM_LEN=256)(input wire clk,rst_n,enable,input wire a_bit1,a_bit2,a_bit3,a_bit4,a_bit5,a_bit6,a_bit7,a_bit8,a_bit9,b_bit1,b_bit2,b_bit3,b_bit4,b_bit5,b_bit6,b_bit7,b_bit8,b_bit9,output reg [STREAM_LEN-1:0] p11,p12,p13,p21,p22,p23,p31,p32,p33,output reg products_done);
reg [7:0] bit_count;
always @(posedge clk or negedge rst_n) begin
 if(!rst_n) begin bit_count<=0;products_done<=0;p11<=0;p12<=0;p13<=0;p21<=0;p22<=0;p23<=0;p31<=0;p32<=0;p33<=0; end
 else if(enable&&!products_done) begin p11[bit_count]<=~(a_bit1^b_bit1);p12[bit_count]<=~(a_bit2^b_bit2);p13[bit_count]<=~(a_bit3^b_bit3);p21[bit_count]<=~(a_bit4^b_bit4);p22[bit_count]<=~(a_bit5^b_bit5);p23[bit_count]<=~(a_bit6^b_bit6);p31[bit_count]<=~(a_bit7^b_bit7);p32[bit_count]<=~(a_bit8^b_bit8);p33[bit_count]<=~(a_bit9^b_bit9);if(bit_count==STREAM_LEN-1) products_done<=1; else bit_count<=bit_count+1'b1; end
end
endmodule
