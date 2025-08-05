`timescale 1ns / 1ps

module Inst_Mem(clk, rst, pc_out,instruction);

input clk,rst;
input [31:0] pc_out;
output [31:0] instruction;
integer i;

reg [31:0] imem [0:63];

always@(posedge clk) begin
if(rst) begin
imem[0]  = 32'h00500513; // addi x10, x0, 5        ; x10 = 5
imem[4]  = 32'h00300593; // addi x11, x0, 3        ; x11 = 3

// R-type: Perform arithmetic/logic using initialized x10 and x11
imem[8]  = 32'h00b50633; // add x12, x10, x11      ; x12 = 5 + 3 = 8
imem[12] = 32'h40b50733; // sub x14, x10, x11      ; x14 = 5 - 3 = 2
imem[16] = 32'h00b547b3; // or  x15, x10, x11      ; x15 = 5 | 3 = 7
imem[20] = 32'h00b557b3; // and x15, x10, x11      ; x15 = 5 & 3 = 1

// S-type: Store x12 and x14 into memory at address x10 (i.e., addr 5)
imem[24] = 32'h00c52023; // sw x12, 0(x10)         ; MEM[5] = 8
imem[28] = 32'h00e52223; // sw x14, 4(x10)         ; MEM[5+4] = 2

// I-type: Load back data to test memory
imem[32] = 32'h00052303; // lw x6, 0(x10)          ; x6 = MEM[5] = 8
imem[36] = 32'h00452383; // lw x7, 4(x10)          ; x7 = MEM[9] = 2

// B-type: Branch if x10 == x11 (false, skip)
imem[40] = 32'h00b50463; // beq x10, x11, +8       ; skip next if not equal

// I-type: This should execute only if branch fails
imem[44] = 32'h00a00893; // addi x17, x0, 10       ; x17 = 10
end
end

assign instruction = imem[pc_out];

endmodule
