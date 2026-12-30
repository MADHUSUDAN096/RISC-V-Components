`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 03:59:41 PM
// Design Name: 
// Module Name: Program_Counter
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


module Program_Count(
    program_counter pcintf
    );
    
    initial begin   // starting address for instruction memory is zero
        pcintf.pc = 32'd0;
    end
    
    always_ff @(posedge pcintf.clk) begin
        pcintf.pc <= pcintf.pc + 4;
    end
endmodule
