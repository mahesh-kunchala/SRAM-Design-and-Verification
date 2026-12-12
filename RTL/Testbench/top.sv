`ifndef TOP_SV
`define TOP_SV

`include "base_test.sv"

module tb;
logic clk=0;
always #5 clk = ~ clk;

//interface
s_inf intf(clk);

//dut
sram dut(.clk(clk), .rst(intf.rst), .wr(intf.wr), .din(intf.din), .rd(intf.rd), .addr(intf.addr), .dout(intf.dout));
base_test t;
initial begin
t=new(intf, intf);
t.run();
$finish;
end
endmodule
`endif
