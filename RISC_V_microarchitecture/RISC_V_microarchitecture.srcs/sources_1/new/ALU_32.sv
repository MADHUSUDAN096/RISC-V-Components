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
    alu_32_bit aluintf
    
//    interface alu_32_bit;
//    logic [31:0] srcA, srcB;
//    logic [1:0] op;
//    logic [31:0] y;
//    logic n, z, c, v;
    
//    modport datapath(input y, n, z, c, v, output srcA, srcB, op);
//endinterface
    
    
//    input logic [31:0] a, b,
//    input logic [1:0] alu_op,
//    output logic [31:0] y,
//    output logic n, z, c, v
    );
    
    
    always@(aluintf.srcA, aluintf.srcB, aluintf.op) begin
        case(aluintf.op)
            2'b00: {aluintf.c,aluintf.y} = aluintf.srcA + aluintf.srcB;
            2'b01: {aluintf.c,aluintf.y} = {1'b0,aluintf.srcA} - {1'b0,aluintf.srcB};
            2'b10: begin aluintf.y = aluintf.srcA & aluintf.srcB; aluintf.c = 0; end
            2'b11: begin aluintf.y = aluintf.srcA | aluintf.srcB; aluintf.c = 0; end
        endcase
        
        aluintf.n = (aluintf.y[31]==1); // negative flag
        aluintf.z = ~|(aluintf.y); // zero flag
        
        if(aluintf.op == 2'b00) 
            aluintf.v = (aluintf.srcA[31] & aluintf.src[31] & ~aluintf.y[31]) | (~aluintf.srcA[31] & ~aluintf.srcB[31] & aluintf.y[31]);
        
        else if(aluintf.op == 2'b01)
            aluintf.v = (aluintf.srcA[31] & ~aluintf.srcB[31] & ~aluintf.y[31]) | (~aluintf.srcA[31] & aluintf.srcB[31] & aluintf.y[31]);
            
        else 
            aluintf.v = 1'b0;
   end
   
   
endmodule