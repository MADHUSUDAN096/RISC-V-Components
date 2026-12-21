`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 12:23:46 AM
// Design Name: 
// Module Name: ALU_32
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


module ALU_32(
    input logic [31:0] a, b,
    input logic [1:0] alu_op,
    output logic [31:0] y,
    output logic n, z, c
    );
    
    
    always@(a, b, alu_op) begin
        case(alu_op)
            2'b00: {c,y} = a + b;
            2'b01: y = a - b;
            2'b10: y = a & b;
            2'b11: y = a | b;
        endcase
        
        n = (y[31]==1); // negative flag
        z = ~|(y); // zero flag
//        c = (c_out==1); // carry flag
   end
   
   
endmodule
