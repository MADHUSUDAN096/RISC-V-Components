`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 11:49:57
// Design Name: 
// Module Name: Shifter_And_Rotator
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
// 00 -> shift left
// 01 -> shift right
// 10 -> 



module Barrel_Shifter(
    input [31:0] a,
    input [1:0] op,
    input [4:0] val,
    output logic [31:0] y
    );
    logic [31:0] temp;
    
    always_comb begin   
        case(op)
            2'b00: y = a << val; // shift left
            
            2'b01: y = a >> val; // shift right
            
            2'b10: begin         // ASR
                temp = a;
                y = a; // to prevent latching when val = 0
                for(int i=0;i<val;i++) begin
                y = {temp[31], temp[31:1]};
                temp = y;
                end
            end
            
            2'b11: begin    // ROR
                temp = a;
                y = a; // to prevent latch when val = 0
                for(int i=0;i<val;i++) begin  
                y =  {temp[0],temp[31:1]};
                temp = y;
                end
            end
            default: y = a;
        endcase
    end
endmodule
