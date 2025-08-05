`timescale 1ns / 1ps

module top_tb;
reg clk,rst;
always #5 clk=~clk;
top dut(.clk(clk),.rst(rst));
initial begin
clk=1;
rst=1;
#10;
rst=0;
#250;
$finish;
end
endmodule
