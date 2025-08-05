`timescale 1ns / 1ps

module ShiftLeft1(offset, newoffset);
input [31:0] offset;
output [31:0] newoffset;
assign newoffset = offset << 1;
endmodule
