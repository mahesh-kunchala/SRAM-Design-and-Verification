`ifndef MONITOR_SV
`define MONITOR_SV

`include "transaction.sv"
`include "sram_coverages.sv"

class monitor;
transaction tr;
mailbox #(transaction) mon2sb;
virtual s_inf.MONITOR vif;
coverage cov;

function new( mailbox #(transaction) mon2sb, virtual s_inf.MONITOR vif, coverage cov);
this.mon2sb = mon2sb;
this.vif = vif;
this.cov = cov;
endfunction

task run();
repeat(122) begin
tr=new();
@(vif.mon_cb);
tr.rst=vif.mon_cb.rst;
tr.wr=vif.mon_cb.wr;
tr.din=vif.mon_cb.din;
tr.rd=vif.mon_cb.rd;
tr.addr=vif.mon_cb.addr;
tr.dout=vif.mon_cb.dout;

  if(cov == null)
                $display("COVERAGE OBJECT IS NOT CONNECTED");
            else begin
                cov.sample_data(
                    tr.rst,
                    tr.wr,
                    tr.rd,
                    tr.addr,
                    tr.din,
                    tr.dout
                );end

if(mon2sb==null)
$display(" MONITOR MAILBOX IS NOT CONNECTED ");
else begin
$display(" MONITOR MAILBOX IS CONNECTED ");
mon2sb.put(tr);
tr.display("MONITOR");
end
end
endtask
endclass
`endif
