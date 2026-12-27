`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 12:49:38 AM
// Design Name: 
// Module Name: pipeline_2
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


module pipeline_2(zout,rs1,rs2,dr,addr,func,clk1,clk2);
input clk1,clk2;
input [3:0]rs1,rs2,dr,func;
input [7:0] addr;
output [15:0]zout;
reg [15:0]L12_A,L12_B,L34_Z,L23_Z;
reg [3:0]L12_func,L12_dr,L23_dr;
reg [7:0]L12_addr,L23_addr,L34_addr;

reg[15:0]regbank[0:15]; // it is a 16*16 register bank
reg[15:0]mem[0:255];  // it is a 16*256 memory bank

assign zout = L34_Z;
always @(posedge clk1) begin 
L12_A <= #2 regbank[rs1];
L12_B <= #2 regbank[rs2];
L12_dr <= #2 dr;
L12_addr <= #2 addr;
L12_func <= #2 func; 
end

always @(posedge clk2) begin 
case (L12_func)
0 : L23_Z <= #2 L12_A + L12_B;
1 : L23_Z <= #2 L12_A - L12_B;
2 : L23_Z <= #2 L12_A * L12_B;
3 : L23_Z <= #2 L12_A;
4 : L23_Z <= #2 L12_B;
5 : L23_Z <= #2 L12_A & L12_B;
6 : L23_Z <= #2 L12_A | L12_B;
7 : L23_Z <= #2 L12_A ^ L12_B;
8 : L23_Z <= #2 -L12_A ;
9 : L23_Z <= #2 -L12_B;
10 : L23_Z <= #2 L12_A >>1;
11 : L23_Z <= #2 L12_A << 1;
default : L23_Z = 16'bz;
endcase
L23_dr <= #2 L12_dr;
L23_addr <= #2 L12_addr;
end 

always @(posedge clk1) begin
L34_Z <= #2 L23_Z;
regbank[L23_dr] <= #2 L23_Z;
L34_addr <= #2 L23_addr;
end
always @(posedge clk2) begin 
mem[addr]<= #2 L34_Z;
end
endmodule
