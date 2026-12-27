`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 12:50:03 AM
// Design Name: 
// Module Name: pipeline_2_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module pipeline_2_tb();
reg [3:0]rs1,rs2,dr,func;
reg clk1,clk2;
reg [7:0]addr;
wire [15:0] zout;
integer k;
pipeline_2 P (zout,rs1,rs2,dr,addr,func,clk1,clk2);

initial begin 
clk1 = 1'b0; clk2 = 1'b0;
repeat (20) begin
#5 clk1 = 1; #5 clk1 = 0;
#5 clk2 = 1 ; #5 clk2 = 0;
end 
end

initial begin 
for(k=0; k<=16 ; k = k+1) begin 
pipeline_2.regbank[k] = k;
end
end

initial begin 
#5 rs1 = 5; rs2 = 2 ; dr = 10 ; func = 0; addr = 125;
#20 rs1 = 9; rs2 = 2 ; dr = 1 ; func = 1; addr = 126;
#20 rs1 =4; rs2 = 2 ; dr = 11 ; func = 2; addr = 127;
#20 rs1 = 3; rs2 = 6 ; dr = 8 ; func = 10; addr = 128;
#20 rs1 = 1; rs2 = 2 ; dr = 14 ; func = 5; addr = 129;
#20 rs1 = 7; rs2 = 4 ; dr = 15 ; func = 2; addr = 130;
end

initial begin 
$dumpfile("pipeline_2.vcd");
$dumpvars("0,pipeline_2_tb");
$monitor("Time = %2d, F = %d", $time,zout);
end
endmodule
