`timescale 1ns/1ps
module sng_array_18(input wire clk,rst_n,enable,input wire [7:0] a11_prob,a12_prob,a13_prob,a21_prob,a22_prob,a23_prob,a31_prob,a32_prob,a33_prob,b11_prob,b12_prob,b13_prob,b21_prob,b22_prob,b23_prob,b31_prob,b32_prob,b33_prob,output wire a_bit1,a_bit2,a_bit3,a_bit4,a_bit5,a_bit6,a_bit7,a_bit8,a_bit9,b_bit1,b_bit2,b_bit3,b_bit4,b_bit5,b_bit6,b_bit7,b_bit8,b_bit9);
sng_unit #(.SEED(8'h01)) a11(clk,rst_n,enable,a11_prob,a_bit1); sng_unit #(.SEED(8'h03)) a12(clk,rst_n,enable,a12_prob,a_bit2); sng_unit #(.SEED(8'h07)) a13(clk,rst_n,enable,a13_prob,a_bit3);
sng_unit #(.SEED(8'h0F)) a21(clk,rst_n,enable,a21_prob,a_bit4); sng_unit #(.SEED(8'h1F)) a22(clk,rst_n,enable,a22_prob,a_bit5); sng_unit #(.SEED(8'h3F)) a23(clk,rst_n,enable,a23_prob,a_bit6);
sng_unit #(.SEED(8'h55)) a31(clk,rst_n,enable,a31_prob,a_bit7); sng_unit #(.SEED(8'hAA)) a32(clk,rst_n,enable,a32_prob,a_bit8); sng_unit #(.SEED(8'hC3)) a33(clk,rst_n,enable,a33_prob,a_bit9);
sng_unit #(.SEED(8'h5A)) b11(clk,rst_n,enable,b11_prob,b_bit1); sng_unit #(.SEED(8'h96)) b12(clk,rst_n,enable,b12_prob,b_bit2); sng_unit #(.SEED(8'h69)) b13(clk,rst_n,enable,b13_prob,b_bit3);
sng_unit #(.SEED(8'hE7)) b21(clk,rst_n,enable,b21_prob,b_bit4); sng_unit #(.SEED(8'h2D)) b22(clk,rst_n,enable,b22_prob,b_bit5); sng_unit #(.SEED(8'h8B)) b23(clk,rst_n,enable,b23_prob,b_bit6);
sng_unit #(.SEED(8'hD4)) b31(clk,rst_n,enable,b31_prob,b_bit7); sng_unit #(.SEED(8'h47)) b32(clk,rst_n,enable,b32_prob,b_bit8); sng_unit #(.SEED(8'hB8)) b33(clk,rst_n,enable,b33_prob,b_bit9);
endmodule
