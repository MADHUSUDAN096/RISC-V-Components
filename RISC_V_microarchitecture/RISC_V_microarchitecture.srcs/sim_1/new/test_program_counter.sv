`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 11:51:22
// Design Name: 
// Module Name: test_program_counter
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


module test_program_counter;
    program_counter pcintf();
    
    Program_Count pc(pcintf); 
    
    initial begin
        pcintf.clk = 1'b0;
        forever #5 pcintf.clk = ~pcintf.clk;
    end
    
    initial begin
        $monitor("%0t, address = %d",$time, pcintf.pc);
    end
    
    initial begin
        #100;
        $finish;
    end
    
endmodule
