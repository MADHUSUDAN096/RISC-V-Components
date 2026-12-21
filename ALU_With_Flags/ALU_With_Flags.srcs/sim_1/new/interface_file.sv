`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 12:47:09 AM
// Design Name: 
// Module Name: interface_file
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


interface alu_32_bit;
    logic [31:0] a, b;
    logic [1:0] alu_op;
    logic [31:0] y;
    logic n, z, c, v;
    logic clk;
    
    modport modul(input a, b, alu_op, output y, n, z, c, v);
    modport tb(input y, n, z, c, v, clk, output a, b, alu_op);
endinterface
