`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 04:22:02 PM
// Design Name: 
// Module Name: Data_Memory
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


module Data_Memory(
    input logic clk, 
    input logic [31:0] addr, 
    input logic [31:0] write_data, 
    input logic write_en,
    output logic [31:0] read_data
    );
    
    // currently we are making 32 x 32 data memory file
    logic [31:0] memory [31:0];
    
    // reading is combinational , writing is sequential
    
    always_comb begin
        read_data <= memory[addr];
    end
    
    always_ff @(posedge clk) begin
        if(write_en) begin
            memory[addr] <= write_data;
            read_data <= 32'bxxxx;
        end 
    end
            
endmodule
