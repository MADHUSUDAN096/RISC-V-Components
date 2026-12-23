`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 10:38:35
// Design Name: 
// Module Name: test_barrel_shifter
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

class transaction;
    rand logic [31:0] a;
    rand logic [4:0] val;
    randc logic [1:0] op;
    logic [31:0] y;
    
endclass : transaction


class generator;
    mailbox #(transaction) gen2driver;
    transaction tr;
    
    function new(mailbox #(transaction) mbx);
        gen2driver = mbx;
    endfunction
    
    
    int count = 20;
    
    task run(); 
        repeat(count) begin
            tr = new();
            tr.randomize(); // with {val inside {0,1,31};
            // a inside {32'h00000001, 32'h80000000, 32'hFFFFFFFF};};
            gen2driver.put(tr);
        end
    endtask : run
    
endclass : generator



class driver;
    mailbox #(transaction) gen2driver;
    virtual shifter_intf.tb intf;
    transaction tr;
    
    function new(mailbox #(transaction) mbx, virtual shifter_intf.tb intf);
        gen2driver = mbx;
        this.intf = intf;
    endfunction
    
    
    int count = 20;
    
    task run();
        repeat(count) begin
            tr = new();
            gen2driver.get(tr);
            
            @(negedge intf.clk) begin
                intf.a = tr.a;
                intf.val = tr.val;
                intf.op = tr.op;
            end
        end
    endtask
endclass : driver



class monitor;
    transaction tr;
    mailbox #(transaction) mon2scr;
    virtual shifter_intf.tb intf;
    
    function new(mailbox #(transaction) mbx, virtual shifter_intf.tb intf);
        this.intf = intf;
        mon2scr = mbx;
    endfunction
    
    
    task run();
        repeat(20) begin
            @(posedge intf.clk) begin
                tr = new();
                tr.a = intf.a;
                tr.op = intf.op;
                tr.val = intf.val;
                tr.y = intf.y;
                
                mon2scr.put(tr);
            end
        end
    endtask
endclass : monitor



class scoreboard;
    transaction tr, expected;
    mailbox #(transaction) mon2scr;
    logic [31:0] temp;
    
    function new(mailbox #(transaction) mbx);
        mon2scr = mbx;
    endfunction
    
    task run(); 
        repeat(20) begin
        mon2scr.get(tr);
        expected = new();
        expected.a = tr.a;
        expected.val = tr.val;
        expected.op = tr.op;
        
        case(expected.op)
            2'b00: expected.y = expected.a << expected.val; // shift left
            2'b01: expected.y = expected.a >> expected.val; // shift right
            2'b10: begin     // ASR
                    temp = expected.a;
                    for(int i=0; i<tr.val; i++) begin   
                        expected.y = {temp[31], temp[31:1]};
                        temp = expected.y;
                    end
                   end
            2'b11: begin    // ROR
                    temp = expected.a;
                    for(int i=0; i<tr.val; i++) begin
                        expected.y = {temp[0], temp[31:1]};
                        temp = expected.y;
                    end
                   end
            default: expected.y = expected.a;
        endcase
        
        if(expected.y === tr.y) begin
            $display("a = %b\t op = %b\t val = %0d\t y = %b\t | status: PASS", tr.a, tr.op, tr.val, tr.y);
        end
        
        else begin
             $error("a = %b\t op = %b\t val = %0d\t y = %b\t | status: FAIL", tr.a, tr.op, tr.val, tr.y);
        end
        end
    endtask
endclass
        
        
class env;
    virtual shifter_intf intf;
    generator gen;
    driver dr;
    monitor mon;
    scoreboard scr;
    
    mailbox #(transaction) gen2driver;
    mailbox #(transaction) mon2scr;
    
    function new(virtual shifter_intf intf);
        this.intf = intf;
        gen2driver = new();
        mon2scr = new();
        
        gen = new(gen2driver);
        dr = new(gen2driver, intf);
        mon = new(mon2scr, intf);
        scr = new(mon2scr);
    endfunction
    
    
    
    task run(); 
        fork
            gen.run();
            dr.run();
            mon.run();
            scr.run();
        join
    endtask
    
endclass : env



program testbench(shifter_intf.tb intf);
    env e1;
    
    initial begin
        e1 = new(intf);
        e1.run();
    end
endprogram


module tb_top;
    shifter_intf intf();
    
    Barrel_Shifter dut(.a(intf.a), .val(intf.val), .op(intf.op), .y(intf.y));
    
    testbench tsb(intf);
    
    initial begin
        intf.clk = 1'b1;
        forever #5 intf.clk = ~intf.clk;
    end
    
//    initial begin
//        #500;
//        $finish;
//    end
    
endmodule
    
    
    
    
        
    

