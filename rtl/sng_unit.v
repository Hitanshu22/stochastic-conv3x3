`timescale 1ns/1ps
module sng_unit #(parameter [7:0] SEED=8'hA5)(input wire clk,rst_n,enable,input wire [7:0] probability,output wire stream_out);
wire [7:0] random_value;
lfsr8 #(.SEED(SEED)) u_lfsr(.clk(clk),.rst_n(rst_n),.enable(enable),.rand_out(random_value));
assign stream_out=(probability>=random_value);
endmodule
