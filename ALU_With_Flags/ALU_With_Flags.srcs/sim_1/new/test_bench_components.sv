`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/21/2026 12:48:57 AM
// Design Name: 
// Module Name: test_bench_components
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
    rand logic [31:0] a, b;
    randc logic [1:0] operation;
    logic [31:0] y;
    logic n, z, c, v;
    
    
    
endclass



class generator;
    mailbox gen2drive;
    int count = 20;
    function new(mailbox mbx);
        gen2drive = mbx;
    endfunction
    
    transaction tr;
    
    task run();
        repeat(count) begin
            tr = new();
            tr.randomize();
            gen2drive.put(tr);
        end
    endtask
    
endclass



class driver;
    virtual alu_32_bit.tb intf;
    transaction tr;
    mailbox gen2drive;
    
    function new(mailbox mbx, virtual alu_32_bit.tb intf);
        this.intf = intf;
        gen2drive = mbx;
    endfunction
    
    task run();
        repeat(20) begin
        @(negedge intf.clk) begin
        gen2drive.get(tr);
        
        // drive the alu
        intf.a = tr.a;
        intf.b = tr.b;
        intf.alu_op = tr.operation;
        end
        end
    endtask
    
endclass


class monitor;
    virtual alu_32_bit.tb intf;
    transaction tr;
    mailbox mon2scr;
    
    function new(mailbox mbx, virtual alu_32_bit.tb intf);
        this.intf = intf;
        mon2scr = mbx;
    endfunction
    
    task run(); 
    repeat(20) begin
        @(posedge intf.clk) begin
        tr = new();
        tr.a = intf.a;
        tr.b = intf.b;
        tr.operation = intf.alu_op;
        tr.y = intf.y;
        tr.n = intf.n;
        tr.z = intf.z;
        tr.c = intf.c;
        tr.v = intf.v;
        
        mon2scr.put(tr);
        end
    end
    endtask
endclass


class scoreboard;
    mailbox mon2scr;
    transaction tr;
    int x = 0;
    logic [31:0] expected;
    logic carry;
    logic e_n, e_z, e_c, e_v;
    
    function new(mailbox mbx);
        mon2scr = mbx;
    endfunction
    
    task run();
        int x = 0;
        repeat(20) begin
        mon2scr.get(tr);
        
        case(tr.operation)
            2'b00: {carry,expected} = tr.a + tr.b;
            2'b01: {carry,expected} = {1'b0,tr.a} - {1'b0,tr.b};
            2'b10: begin expected = tr.a & tr.b; carry = 1'b0; end
            2'b11: begin expected = tr.a | tr.b; carry = 1'b0; end
        endcase
        
        
        e_n = (expected[31]==1);
        e_z = ~|(expected);
        e_c = (carry==1);
        
        if(tr.operation == 2'b00) 
            e_v = (tr.a[31] & tr.b[31] & ~expected[31]) | (~tr.a[31] & ~tr.b[31] & expected[31]);
        
        else if(tr.operation == 2'b01)
            e_v = (tr.a[31] & ~tr.b[31] & ~expected[31]) | (~tr.a[31] & tr.b[31] & expected[31]);
            
        else 
            e_v = 1'b0;
        
        if(expected === tr.y && e_n === tr.n && e_z === tr.z && e_c === tr.c && e_v ===tr.v) begin
            $display("[test: %0d]\t a = %0d\t b = %0d\t op = %0d\t y = %0d\t n = %b\t z = %b\t c = %b\t v=%b\t |status: Pass",
            x, tr.a, tr.b, tr.operation, tr.y, tr.n, tr.z, tr.c,tr.v);
            x++;
        end
        
        else begin
            $error("[test: %0d]\t a = %0d\t b = %0d\t op = %0d\t y = %0d\t n = %b\t z = %b\t c = %b\t v = %b\t |status: Failed",
            x, tr.a, tr.b, tr.operation, tr.y, tr.n, tr.z, tr.c, tr.v);
            x++;
        end
        end
        
        
    endtask
    
endclass



class env;
    generator gn;
    driver dr;
    monitor mn;
    scoreboard sc;
    
    mailbox gen2drive;
    mailbox mon2scr;
    
    virtual alu_32_bit.tb intf;
    
    function new(virtual alu_32_bit.tb intf);
        this.intf = intf;
        gen2drive = new();
        mon2scr = new();
        gn = new(gen2drive);
        dr = new(gen2drive, intf);
        mn = new(mon2scr, intf);
        sc = new(mon2scr);
    endfunction
    
    
    task run();
        fork
            gn.run();
            dr.run();
            mn.run();
            sc.run();
        join
    endtask
endclass



program testbench(alu_32_bit.tb intf);

    env e1;
    
    initial begin
        e1 = new(intf);
        e1.run();
    end
endprogram


module tb_top;

    alu_32_bit intf();
    
    ALU_32 dut(.a(intf.a), 
    .b(intf.b), 
    .alu_op(intf.alu_op), 
    .y(intf.y), 
    .n(intf.n), 
    .z(intf.z),
    .c(intf.c),
    .v(intf.v));
   
    testbench tsb(intf);
    
    initial begin
        intf.clk = 1'b1;
        forever #5 intf.clk = ~intf.clk;
    end
    
endmodule