`ifndef GENERATOR_SV
`define GENERATOR_SV

`include "transaction.sv"

class generator;
transaction tr;
mailbox #(transaction) gen2drv;

function new(mailbox #(transaction) gen2drv);
this.gen2drv=gen2drv;
endfunction

// directed stimulus
task send(bit rst, bit wr, bit rd, bit [7:0] din, bit [3:0]addr);
tr=new();
tr.rst = rst;
tr.wr = wr;
tr.din = din;
tr.addr = addr;
tr.rd = rd;
gen2drv.put(tr);
tr.display("DIRECTED GENERATOR");
endtask


//using randomization
task run();
repeat(10) begin
tr=new();
if(!tr.randomize())
$display(" GENERATOR : RANDOMIZATION FAILED ");
else 
begin
$display(" GENERATOR : RANDOMIZATION DONE ");
if(gen2drv==null)
$display(" ERROR : GENERATOR MAILBOX IS NULL");
else begin
$display(" GENERATOR MAILBOX IS CONNECTED ");
gen2drv.put(tr);
$display("               ");
tr.display("GENERATOR");
$display("               ");
end
end
end
endtask
endclass
`endif
