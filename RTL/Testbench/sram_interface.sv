interface s_inf(input logic clk);
logic rst;
logic [7:0]din;
logic wr;
logic rd;
logic [3:0]addr;
logic [7:0]dout;

clocking drv_cb @(negedge clk);
default input#1 output #0;
output rst;
output wr;
output din;
output rd;
output addr;
endclocking

clocking mon_cb @(posedge clk);
default input #0 output #0 ;
input rst;
input wr;
input rd;
input din;
input addr;
input dout;
endclocking

modport DRIVER (clocking drv_cb);
modport MONITOR (clocking mon_cb);

endinterface
