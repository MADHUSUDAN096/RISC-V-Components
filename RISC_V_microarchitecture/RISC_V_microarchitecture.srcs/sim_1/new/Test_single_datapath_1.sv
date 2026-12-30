`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 09:09:50 PM
// Design Name: 
// Module Name: Test_single_datapath_1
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


module Test_single_datapath_1(
    
    );
    
    logic clk;
    
    
    initial begin 
        clk = 1'b0;
        forever #10 clk = ~ clk;
    end
    
    single_cycle_datapath scd(.clk(clk));
    
    initial begin
        scd.im1.instructions[0] = 32'h00C4A303;
        scd.regfile.x[9] = 32'h00000004;
        scd.dm.memory[16] = 32'hFFFFCCCC;
    end
    
    
    
    initial begin
        $monitor("intruction => %h", scd.instr);
        $monitor("reg_src => %b", scd.regfile.x[9]);
        $monitor("reg_dest => %b", scd.regfile.x[6]);
    
    
    end
endmodule
