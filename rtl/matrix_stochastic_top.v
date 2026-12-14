`timescale 1ns/1ps
module matrix_stochastic_top(input wire clk,rst_n,input wire product_enable,add_enable,input wire [23:0] a_row1_in,a_row2_in,a_row3_in,input wire [23:0] b_row1_in,b_row2_in,b_row3_in,output wire signed [15:0] conv_out);
wire [7:0] a11,a12,a13,a21,a22,a23,a31,a32,a33; wire signed [7:0] b11,b12,b13,b21,b22,b23,b31,b32,b33;
matrix_input mi(clk,rst_n,a_row1_in,a_row2_in,a_row3_in,b_row1_in,b_row2_in,b_row3_in,a11,a12,a13,a21,a22,a23,a31,a32,a33,b11,b12,b13,b21,b22,b23,b31,b32,b33);
wire [7:0] ap11,ap12,ap13,ap21,ap22,ap23,ap31,ap32,ap33,bp11,bp12,bp13,bp21,bp22,bp23,bp31,bp32,bp33;
signed_to_bipolar_prob #(.IS_KERNEL(0)) x1(a11,ap11); signed_to_bipolar_prob #(.IS_KERNEL(0)) x2(a12,ap12); signed_to_bipolar_prob #(.IS_KERNEL(0)) x3(a13,ap13); signed_to_bipolar_prob #(.IS_KERNEL(0)) x4(a21,ap21); signed_to_bipolar_prob #(.IS_KERNEL(0)) x5(a22,ap22); signed_to_bipolar_prob #(.IS_KERNEL(0)) x6(a23,ap23); signed_to_bipolar_prob #(.IS_KERNEL(0)) x7(a31,ap31); signed_to_bipolar_prob #(.IS_KERNEL(0)) x8(a32,ap32); signed_to_bipolar_prob #(.IS_KERNEL(0)) x9(a33,ap33);
signed_to_bipolar_prob #(.IS_KERNEL(1)) k1(b11,bp11); signed_to_bipolar_prob #(.IS_KERNEL(1)) k2(b12,bp12); signed_to_bipolar_prob #(.IS_KERNEL(1)) k3(b13,bp13); signed_to_bipolar_prob #(.IS_KERNEL(1)) k4(b21,bp21); signed_to_bipolar_prob #(.IS_KERNEL(1)) k5(b22,bp22); signed_to_bipolar_prob #(.IS_KERNEL(1)) k6(b23,bp23); signed_to_bipolar_prob #(.IS_KERNEL(1)) k7(b31,bp31); signed_to_bipolar_prob #(.IS_KERNEL(1)) k8(b32,bp32); signed_to_bipolar_prob #(.IS_KERNEL(1)) k9(b33,bp33);
wire a1,a2,a3,a4,a5,a6,a7,a8,a9,b1,b2,b3,b4,b5,b6,b7,b8,b9;
sng_array_18 sa(clk,rst_n,product_enable,ap11,ap12,ap13,ap21,ap22,ap23,ap31,ap32,ap33,bp11,bp12,bp13,bp21,bp22,bp23,bp31,bp32,bp33,a1,a2,a3,a4,a5,a6,a7,a8,a9,b1,b2,b3,b4,b5,b6,b7,b8,b9);
wire [255:0] p11,p12,p13,p21,p22,p23,p31,p32,p33; wire products_done;
stochastic_product_regs_9 pr(clk,rst_n,product_enable,a1,a2,a3,a4,a5,a6,a7,a8,a9,b1,b2,b3,b4,b5,b6,b7,b8,b9,p11,p12,p13,p21,p22,p23,p31,p32,p33,products_done);
reg products_ready; always @(posedge clk or negedge rst_n) if(!rst_n) products_ready<=0; else if(products_done) products_ready<=1;
wire signed [15:0] sum_result; wire sum_done;
stochastic_sum_9_bipolar su(clk,rst_n,add_enable&&products_ready,p11,p12,p13,p21,p22,p23,p31,p32,p33,sum_result,sum_done);
assign conv_out=sum_result;
endmodule
