`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/27/2026 12:25:43 AM
// Design Name: 
// Module Name: single_cycle_datapath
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



module single_cycle_datapath(
    input logic clk
    );
    
    
    // interfaces
    program_counter pcintf();
    alu_32_bit aluintf();
    data_mem dataintf();
    reg_file regintf();
    instr_mem instintf();
    
    
    logic [31:0] instr;
    logic [31:0] imm_value;
    // logic [4:0] read_addr1, read_addr2; // operand registers
    logic [4:0] rd; // destination register
    logic [2:0] funct3;
    logic [6:0] funct7;
    logic [6:0] op;
    
    enum {R, I, S, B, U, J, R4, M} instr_type; // here M is added only for default case
    
    // specific instructions inside each instruction class
    enum {lb, lh, lw, lbu, lhu, addi, slli, slti, sltiu, xori, srli, srai, ori, andi} I_instr;
    
    enum {add, sub, sll, slt, sltu, xorr, srl, sra, orr, andr} R_instr; // added suffix r to xor, or and and to prevent token conflicts
    
    
    
    // Instruction Set Architecture
    
    // type of instruction R, S, U, I
    always_comb begin
        case(op) 
            // I type
            7'd3: instr_type = I;
            7'd19: instr_type = I;
            7'd103: instr_type = I;
            
            // R type
            7'd51: instr_type = R;
            
            // U type
            7'd23: instr_type = U;
            7'd55: instr_type = U;
            
            // B type
            7'd99: instr_type = B;
            
            7'd35: instr_type = S;
            
            7'd111: instr_type = J;
            
            default: instr_type = M; // currently assigning M as default
        endcase
    end
    
    
    
    
    
    // FETCH 
    Program_Count pc1(pcintf); // (at posedge clk) program counter changes new instruction fetched
    Instruction_Memory im1(instintf);
    register_file regfile(regintf);
    ALU_32 alu(aluintf);
    Data_Memory dm(dataintf);
    
    
    // connecting the clocks
    assign pcintf.datapath.clk = clk;
    assign dataintf.datapath.clk = clk;
    assign regintf.datapath.clk = clk;
    
    
    // connecting modport signals
    assign instintf.address = pcintf.pc; // program counter is connected to instruction memory
    assign instr = instintf.datapath.read_data;
    
      task alu_calc;
        input logic [31:0] a, b;
        input logic [1:0] alu_op;
        
        aluintf.datapath.srcA = a;
        aluintf.datapath.srcB = b;
        aluintf.datapath.op = alu_op;
   endtask
   
   
   task reg_write;
        input logic [31:0] rd;
        input logic [31:0] write_data;
        
        regintf.datapath.addr_3 = rd;
        regintf.datapath.write_data = write_data;
        regintf.datapath.write_en = 1'b1;
   endtask
    
    
    always_comb begin
        
        op = instr[6:0];
        imm_value = 32'd0; // default assignment to prevent latches
        // DECODE
        // first recognize the type of instruction that will help to decode
        // instruction also have immediate 12 bit values 
        // since alu operates on 32 bits we need to sign extend them
        case(instr_type) 
            I : begin // I type -> Immediate value :)
                    imm_value = {{20{instr[31]}}, instr[31:20]}; // sign extend operation
                    regintf.datapath.addr_1 = instr[19:15];
                    regintf.datapath.addr_2 = 5'd0;
                    funct3 = instr[14:12];
                    funct7 = instr[31:25]; // only when funct3 101 for two conflicting instructions
                    rd = instr[11:7];
                 end
                 
            R : begin // R type -> Register type
                    funct7 = instr[31:25];
                    regintf.datapath.addr_2 = instr[24:20];
                    regintf.datapath.addr_1 = instr[19:15];
                    funct3 = instr[14:12];
                    rd = instr[11:7];
                 end   
                 
            default: begin
                    $display("Current instruction type is 'M'");
                    regintf.datapath.addr_1 = 5'd0;
                    regintf.datapath.addr_2 = 5'd0;
                    rd = 5'd0;
                    funct3 = 3'd0;
                    funct7 = 7'd0;
                    end
        endcase
        
        
        // we have recognized type of instruction now we need to recognize the exact instruction using funct3 and funct7
        case(instr_type) 
            I : begin
                  case(funct3) 
                    3'b000: I_instr = (op == 7'd3)? lb : addi;  
                    3'b001: I_instr = (op == 7'd3)? lh : slli;
                    3'b010: I_instr = (op == 7'd3)? lw : slti;
                    3'b100: I_instr = (op == 7'd3)? lbu: xori;
                    3'b101: I_instr = (op == 7'd3)? lhu: (funct7 == 7'd0)? srli : srai;
                    3'b110: I_instr = ori;
                    3'b111: I_instr = andi;
                  endcase
                end
                
            R : begin
                  case(funct3)
                    3'b000: R_instr = (funct7 == 7'd0)? add : sub;
                    3'b001: R_instr = sll;
                    3'b010: R_instr = slt;
                    3'b011: R_instr = sltu;
                    3'b100: R_instr = xorr;
                    3'b101: R_instr = (funct7 == 7'd0)? srl : sra;
                    3'b110: R_instr = orr;
                    3'b111: R_instr = andr;
                  endcase
                end
                
            default: $display("Instruction type is M");
        endcase  
        
        
        // EXECUTE
        // according to my understanding instruction fetching and writing operation are synchronous rest is asynchronous
        case(instr_type) 
            I : begin
                    case(I_instr)
                        lb: begin // alu calculates address and passes to data memory
                            alu_calc(regintf.datapath.addr_1, imm_value, 2'b00); // data memory address has been calculated
                            dataintf.datapath.addr = aluintf.y;
                            end
                            
                        lw: begin
                            alu_calc(regintf.datapath.addr_1, imm_value, 2'b00);
                            dataintf.datapath.addr = aluintf.y;
                            end
                            
                    endcase
                end
                
            default: $display("Instruction type not I");
        endcase
    end
    
    
    // at clock edge read the instruction from instruction memory

        
        
   always_ff @(posedge clk) begin
        regintf.datapath.write_en <= 1'b0;
        dataintf.datapath.write_en <= 1'b0;
        
        case(instr_type) 
            I : begin
                    case(I_instr)
                        lb: reg_write(rd, dataintf.datapath.read_data[7:0]);
                        lw: reg_write(rd, dataintf.datapath.read_data);
                    endcase
                end
                
            default: $display("Instruction type not I");
        endcase
    end
        
    
endmodule
