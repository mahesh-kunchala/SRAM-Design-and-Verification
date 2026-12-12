`ifndef TRANSACTION
`define TRANSACTION

class transaction;
bit rst;
randc logic [7:0] din;
randc logic wr;
randc logic [3:0]addr;
randc logic rd;
logic [7:0] dout;

constraint c_addr{ addr inside {[0:15]};}

function void display(string name);
    $display("[%s] | RST=%0b | WR=%0b | RD=%0b | ADDR=%0d | DIN=%0d | DOUT=%0d",
             name, rst, wr, rd, addr, din, dout);
endfunction

endclass
`endif
