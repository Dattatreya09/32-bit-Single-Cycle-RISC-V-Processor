`timescale 1ns / 1ps

module ALU(i1, i2, alu_ctrl, result, zero);

input [31:0] i1, i2;         
input [3:0] alu_ctrl;
output reg [31:0] result;
output zero;
    // Zero flag
    assign zero = (result == 32'b0);

    always @(*) begin
        case (alu_ctrl)
            4'b0010: result = i1 + i2;          // ADD operation
            4'b0110: result = i1 - i2;          // SUB operation
            4'b0000: result = i1 & i2;          // AND operation
            4'b0001: result = i1 | i2;          // OR operation
            default: result = 32'b0;               // Default case
        endcase
    end

endmodule

