`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 12:27:19 AM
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


interface program_counter;
    logic clk;
    logic [31:0] pc;
    modport datapath(input pc, output clk);
endinterface


interface instr_mem;
    logic [31:0] address;
    logic [31:0] read_data;
endinterface


interface alu_32_bit;
    logic [31:0] srcA, srcB;
    logic [1:0] op;
    logic [31:0] y;
    logic n, z, c, v;
    
    modport datapath(input y, n, z, c, v, output srcA, srcB, op);
endinterface


interface data_mem;
    logic clk;
    logic [31:0] addr;
    logic [31:0] write_data;
    logic write_en;
    logic [31:0] read_data;
    
    modport datapath(input read_data, output write_data, write_en, addr, clk);
endinterface



interface reg_file;
    logic [4:0] addr_1, addr_2, addr_3;
    logic [31:0] write_data;
    logic write_en;
    logic clk;
    logic [31:0] read_data1, read_data2;
    
    modport datapath(input read_data1, read_data2, output addr_1, addr_2, addr_3, write_data, write_en, clk);
endinterface
