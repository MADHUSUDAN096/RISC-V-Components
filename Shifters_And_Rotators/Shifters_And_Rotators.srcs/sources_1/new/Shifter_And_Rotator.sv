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
    input op,
    input [4:0] val,
    output logic [31:0] y
    );
    
    
    always_comb begin   
        case(op)
            1'b0: y = a << val;
            1'b1: y = a >> val;
            default: y = a;
        endcase
    end
endmodule
