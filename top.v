`timescale 1ns / 1ps

module top(input clk,rst);

wire [31:0] pc_out, instruction, read_data1, read_data2, ALUip2, ALUresult, Imm, ShiftedImm, next_pc, pc_new, pc_in, write_data, dout;
wire RegWrite, Branch, MemRead, MemWrite, MemtoReg, ALUSrc, mux1sel, Zero;
wire [1:0] ALUOp;
wire [3:0] alu_ctrl;

Program_Counter PC(.clk(clk),.rst(rst),.pc_in(pc_in),.pc_out(pc_out));
Inst_Mem IM(.clk(clk), .rst(rst), .pc_out(pc_out),.instruction(instruction));
PCplus4 PCP(.pc_out(pc_out), .next_pc(next_pc));
PCplusoffset PCPO(.pc_out(pc_out), .offset(ShiftedImm), .pc_new(pc_new));
Register_File RF(.clk(clk), .rst(rst), .rs1(instruction[19:15]), .rs2(instruction[24:20]), .rd(instruction[11:7]), .write_data(write_data), .read_data1(read_data1), .read_data2(read_data2), .regwrite(RegWrite));
mux M1(.i0(next_pc), .i1(pc_new), .sel(mux1sel), .y(pc_in));
mux M2(.i0(read_data2), .i1(Imm), .sel(ALUSrc), .y(ALUip2));
mux M3(.i0(ALUresult), .i1(dout), .sel(MemtoReg), .y(write_data));
ImmGen IG(.instruction(instruction), .imm(Imm));
ShiftLeft1 SL(.offset(Imm), .newoffset(ShiftedImm));
Data_Memory DM(.clk(clk), .rst(rst), .MemWrite(MemWrite), .MemRead(MemRead), .address(ALUresult), .write_data(read_data2), .dout(dout));
Control_Unit CU(.opcode(instruction[6:0]), .Branch(Branch), .MemRead(MemRead), .MemtoReg(MemtoReg), .ALUOp(ALUOp), .MemWrite(MemWrite), .ALUSrc(ALUSrc), .RegWrite(RegWrite));
ALU_Control AC(.aluop(ALUOp), .funct3(instruction[14:12]), .funct7(instruction[30]), .alu_ctrl(alu_ctrl));
ALU ALU(.i1(read_data1), .i2(ALUip2), .alu_ctrl(alu_ctrl), .result(ALUresult), .zero(Zero));
and u1 (mux1sel, Branch, Zero);

endmodule
