`timescale 1ns/1ps
module lfsr8 #(parameter [7:0] SEED=8'hA5)(input wire clk,rst_n,enable,output reg [7:0] rand_out);
wire feedback=rand_out[7]^rand_out[5]^rand_out[4]^rand_out[3];
always @(posedge clk or negedge rst_n) begin if(!rst_n) rand_out<=SEED; else if(enable) rand_out<={rand_out[6:0],feedback}; end
endmodule
