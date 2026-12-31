`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 04:04:02 PM
// Design Name: 
// Module Name: register_file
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


module register_file(
    reg_file regintf // earlier used ports now using interfaces
//    input logic [4:0] addr_1, addr_2, addr_3, 
//    input logic [31:0] write_data, 
//    input logic write_en, 
//    input logic clk, 
//    output logic [31:0] read_data1, read_data2
    );
    
    // to refer a register there are two naming styles
    // one is x[number of register]
    // second is its functional name like s0, t0
    // to implement functional name we are using localparam
    // a parameter can be overriden, a localparam can not be overriden
    
    localparam zero = 5'd0;
    localparam ra = 5'd1;
    localparam sp = 5'd2;
    localparam gp = 5'd3;
    localparam tp = 5'd4;
    localparam t0 = 5'd5, t1 = 5'd6, t2 = 5'd7;
    localparam s0 = 5'd8, fp = 5'd8;
    localparam s1 = 5'd9;
    localparam a0 = 5'd10, a1 = 5'd11;
    localparam a2 = 5'd12, a3 = 5'd13, a4 = 5'd14, a5 = 5'd15, a6 = 5'd16, a7 = 5'd17;
    localparam s2 = 5'd18, s3 = 5'd19, s4 = 5'd20, s5 = 5'd21, s6 = 5'd22, s7 = 5'd23;
    localparam s8 = 5'd24, s9 = 5'd25, s10 = 5'd26, s11 = 5'd27;
    localparam t3 = 5'd28, t4 = 5'd29, t5 = 5'd30, t6 = 5'd31;
    
    
    
    logic [31:0] x [31:0]; // 32 - element , 32 bit registers
    
    // reading is combinational, writing is sequential
    always_comb begin
        regintf.read_data1 = (regintf.addr_1 == 5'd0)? 32'd0 : x[regintf.addr_1];
        regintf.read_data2 = (regintf.addr_2 == 5'd0)? 32'd0 : x[regintf.addr_2];
    end
    
    
    
    always_ff @(posedge regintf.clk) begin 
    
        if(regintf.write_en && regintf.addr_3 != 0) // register 0 is hardwired to value 0
            x[regintf.addr_3] <= regintf.write_data;
            
    end
    
endmodule
