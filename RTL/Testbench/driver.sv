`ifndef DRIVER_SV
`define DRIVER_SV

`include "transaction.sv"

class driver;
virtual s_inf.DRIVER vif;
mailbox #(transaction) gen2drv;

function new(mailbox #(transaction) gen2drv, virtual s_inf.DRIVER vif);
this.gen2drv=gen2drv;
this.vif=vif;
endfunction

// using randomization
task run();
transaction tr;
// drive transactions
repeat(122) begin
gen2drv.get(tr);
@(vif.drv_cb);
vif.drv_cb.rst <= tr.rst;
vif.drv_cb.wr <= tr.wr;
vif.drv_cb.din <= tr.din;
vif.drv_cb.rd <= tr.rd;
vif.drv_cb.addr <= tr.addr;
tr.display("DRIVER");
end
endtask
endclass
`endif

