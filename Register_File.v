`timescale 1ns / 1ps

module Register_File(clk, rst, rs1, rs2, rd, write_data, read_data1, read_data2, regwrite);

input clk,rst,regwrite;
input [4:0] rs1, rs2, rd;
input [31:0] write_data;
output [31:0] read_data1, read_data2;
integer i;

reg [31:0] regfile [0:31];

//sequential logic for writing data
always@(posedge clk) begin
if(rst) begin
for(i=0; i<32; i=i+1) begin
regfile[i] <= 0;
end
end
else if(regwrite) regfile[rd]<=write_data;
end

//combinational logic for reading data
assign read_data1 = (rs1==5'd0) ? 32'd0 : regfile[rs1]; //x0 is hardcoded to value 0 in the register file, it cannot be modifed
assign read_data2 = (rs2==5'd0) ? 32'd0 : regfile[rs2];

endmodule
