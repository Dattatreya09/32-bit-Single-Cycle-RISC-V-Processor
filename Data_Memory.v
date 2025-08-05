`timescale 1ns / 1ps

module Data_Memory(clk, rst, MemWrite, MemRead, address, write_data, dout);

input clk,rst,MemWrite,MemRead;
input [31:0] address, write_data;
output [31:0] dout;
integer i;

reg [31:0] mem [0:63];

always@(posedge clk) begin
if(rst) begin
for(i=0; i<64; i=i+1) begin
mem[i]<=0;
end
end
else if(MemWrite) mem[address]<=write_data;
end

assign dout = (MemRead) ? mem[address] : 32'd0;

endmodule
