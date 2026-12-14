`timescale 1ns/1ps
module stochastic_sum_9_bipolar #(parameter STREAM_LEN=256)(input wire clk,rst_n,enable,input wire [STREAM_LEN-1:0] p11,p12,p13,p21,p22,p23,p31,p32,p33,output reg signed [15:0] bipolar_sum,output reg sum_done);
reg [7:0] bit_count; reg [11:0] total_ones; reg [3:0] ones_this_cycle; integer final_ones;
always @(posedge clk or negedge rst_n) begin
 if(!rst_n) begin bit_count<=0;total_ones<=0;bipolar_sum<=0;sum_done<=0; end
 else if(enable&&!sum_done) begin
  ones_this_cycle=p11[bit_count]+p12[bit_count]+p13[bit_count]+p21[bit_count]+p22[bit_count]+p23[bit_count]+p31[bit_count]+p32[bit_count]+p33[bit_count];
  if(bit_count==STREAM_LEN-1) begin final_ones=total_ones+ones_this_cycle;bipolar_sum<=2*final_ones-9*STREAM_LEN;total_ones<=final_ones;sum_done<=1; end
  else begin total_ones<=total_ones+ones_this_cycle;bit_count<=bit_count+1'b1;end
 end
end
endmodule
