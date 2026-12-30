`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.12.2026 22:19:51
// Design Name: 
// Module Name: test_register_file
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

class testing;
    randc logic [31:0] reg1;
    randc logic [31:0] reg2;
    randc logic [31:0] reg3;
    
    logic [4:0] written_address [$];
    
    constraint reg_value { reg1 != reg2; reg2 != reg3;
                           reg1 inside {written_address};
                           reg2 inside {written_address};
                           };
    
    
    
endclass



module test_register_file;
    reg_file regintf();
    
    register_file rf(regintf);
    
    testing obj1, obj2;
    
    // clock block
    initial begin
        regintf.clk = 1'b1;
        forever #5 regintf.clk = ~regintf.clk;
    end
    
    
    // block for reading values
    initial begin 
        repeat(1000) begin
           obj1 = new();
           obj1.randomize();
           regintf.addr_1 = obj1.reg1;
           regintf.addr_2 = obj1.reg2;
           $display();
        end
    end 
    
    // approach to work on:
    // make write operation
    // the address on which write operation is performed should to added to range of read addresses
    // then value must be compared
    
endmodule
