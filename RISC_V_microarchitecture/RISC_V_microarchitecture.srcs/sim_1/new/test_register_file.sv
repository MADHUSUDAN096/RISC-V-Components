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
    randc bit [4:0] reg1;
    randc bit [4:0] reg2;
    randc bit [4:0] reg3;
    
    static logic [4:0] written_address [$];
    
    constraint reg_value { reg1 != reg3; reg2 != reg3;
                           reg1 inside {written_address, 5'd0};
                           reg2 inside {written_address, 5'd0};
                           };
    
    
    
endclass



module test_register_file;
    reg_file regintf();
    
    register_file rf(regintf);
    
    testing obj1, obj2;
    
    // clock block
    initial begin
        regintf.clk = 1'b0;
        forever #5 regintf.clk = ~regintf.clk;
    end
    
    
    
    // writing block
    initial begin
        #2;
        obj2 = new();
        obj2.rand_mode(0);
        obj2.reg3.rand_mode(1);
        repeat(50) begin  
            
            if(obj2.randomize()) begin
                regintf.addr_3 = obj2.reg3;
                regintf.write_en = 1'b1;
                regintf.write_data = $random;
                #10;
                regintf.write_en = 1'b0;
                obj2.written_address.push_back(obj2.reg3);
                $display("Written to register: %d", obj2.reg3);
            end
            
            else
                $error("Failed to randomize");
                
        end
        
        // reading values
        obj1 = new();
        obj1.reg3.rand_mode(0);
        
        repeat(100) begin
           if(obj1.randomize()) begin
                regintf.addr_1 = obj1.reg1;
                regintf.addr_2 = obj1.reg2;
                #2;
                $display("reg1 -> %d\t value -> %d", regintf.addr_1, regintf.read_data1);
                $display("reg2 -> %d\t value -> %d", regintf.addr_2, regintf.read_data2);
           end
           
           else
                $error("Failed to randomize");
           
        end
    end
            
    
    // approach to work on:
    // make write operation
    // the address on which write operation is performed should be added to range of read addresses
    // then value must be compared
    
endmodule
