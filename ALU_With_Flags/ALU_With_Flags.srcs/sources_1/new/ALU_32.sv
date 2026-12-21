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
// When two numbers having the same sign produce a result with the opposite sign, overflow occurs.

module ALU_32(
    input logic [31:0] a, b,
    input logic [1:0] alu_op,
    output logic [31:0] y,
    output logic n, z, c, v
    );
    
    
    always@(a, b, alu_op) begin
        case(alu_op)
            2'b00: {c,y} = a + b;
            2'b01: {c,y} = {1'b0,a} - {1'b0,b};
            2'b10: begin y = a & b; c = 0; end
            2'b11: begin y = a | b; c = 0; end
        endcase
        
        n = (y[31]==1); // negative flag
        z = ~|(y); // zero flag
        
        if(alu_op == 2'b00) 
            v = (a[31] & b[31] & ~y[31]) | (~a[31] & ~b[31] & y[31]);
        
        else if(alu_op == 2'b01)
            v = (a[31] & ~b[31] & ~y[31]) | (~a[31] & b[31] & y[31]);
            
        else 
            v = 1'b0;
   end
   
   
endmodule
