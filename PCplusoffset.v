`timescale 1ns / 1ps

module PCplusoffset(pc_out, offset, pc_new);

input [31:0] pc_out, offset;
output [31:0] pc_new;

assign pc_new = pc_out + offset;

endmodule
