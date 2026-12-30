`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 16:06:05
// Design Name: 
// Module Name: test_pc_im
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


module test_pc_im;
    program_counter pcintf();
    instr_mem imintf();
    
    Program_Count pc(pcintf);
    Instruction_Memory im(imintf);
    
    // connecting pc and instr mem
    assign imintf.address = pcintf.pc;
    
    logic [31:0] temp [1023:0];
    
    initial begin
        // putting some instrutions in memory
        for(int i=0; i<1024; i++) begin
            im.instructions[i] = $urandom;
            temp[i] = im.instructions[i];
        end
        
        
        // clock to the pc
        pcintf.clk = 1'b1;
        forever #2 pcintf.clk = ~pcintf.clk;
    end
    
    initial begin
        #2000;
        $finish;
    end
    
    
    // testing
    always_ff @(posedge pcintf.clk) begin
        if(imintf.read_data == temp[pcintf.pc>>2])
            $display("pc = %0d\t instruction[%0d] = %h\t |PASS",pcintf.pc, pcintf.pc>>2, imintf.read_data);
        
        else 
            $error("FAIL");
   end
    
endmodule
