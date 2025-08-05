`timescale 1ns / 1ps

module PCplus4(pc_out, next_pc);

input [31:0] pc_out;
output reg [31:0] next_pc;

always@(*) begin
next_pc=pc_out+32'd4;
end

endmodule
