`timescale 1ns / 1ps

module Program_Counter(clk,rst,pc_in,pc_out);

input clk,rst;
input [31:0] pc_in;
output reg [31:0] pc_out;

always@(posedge clk) begin
if(rst) pc_out<=32'd0; // reset the Program Counter to address 0
else pc_out<=pc_in; // send the next address to the instruction memory
end

endmodule
