`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 04:00:41 PM
// Design Name: 
// Module Name: Instruction_Memory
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


module Instruction_Memory(
    instr_mem intf
    );
    
    logic [31:0] instructions [1023:0];
    assign intf.read_data = instructions[intf.address>>2];
    
    // putting some instruction for testing
    // We are putting instructions directly inside module because currently our instruction memory does not support write operations
    
    
endmodule
