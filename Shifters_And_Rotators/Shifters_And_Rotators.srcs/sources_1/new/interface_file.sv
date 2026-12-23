interface shifter_intf;
    logic [31:0] a;
    logic clk;
    logic [1:0] op;
    logic [4:0] val;
    logic [31:0] y;
    
    modport modul(input a, op, val, output y);
    modport tb(input y, clk, output a, op, val);
endinterface
    