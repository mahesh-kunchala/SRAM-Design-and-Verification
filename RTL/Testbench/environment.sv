`ifndef ENVIRONMENT_SV
`define ENVIRONMENT_SV

`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"

class environment;
generator gen;
driver drv;
monitor mon;
coverage cov;
scoreboard sb;

mailbox #(transaction) gen2drv;
mailbox #(transaction) mon2sb;

virtual s_inf.DRIVER drv_vif;
virtual s_inf.MONITOR mon_vif;

function new(virtual s_inf.DRIVER drv_vif, virtual s_inf.MONITOR mon_vif);
this.drv_vif=drv_vif;
this.mon_vif=mon_vif;
endfunction


task directed_test();

// RESET CONDITION
gen.send(1'b1, 1'b0, 1'b0, 8'b11111111, 4'b1111);
gen.send(1'b1, 1'b1, 1'b0, 8'b11111111, 4'b1111);
gen.send(1'b1, 1'b0, 1'b1, 8'b11111111, 4'b1111);
gen.send(1'b1, 1'b1, 1'b1, 8'b11111111, 4'b1111);

// IDLE OPERATION
gen.send(1'b0, 1'b0, 1'b0, 8'b11111111, 4'b1111);

// WRITE OPERATION - ALL 16 ADDRESSES
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b0000);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b0001);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b0010);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b0011);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b0100);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b0101);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b0110);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b0111);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b1000);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b1001);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b1010);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b1011);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b1100);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b1101);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000111, 4'b1110);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000101, 4'b1111);

// READ OPERATION - ALL 16 ADDRESSES
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0001);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0011);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0100);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0101);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0110);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0111);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1001);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1011);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1100);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1101);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1110);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1111);

// SIMULTANEOUS READ AND WRITE
gen.send(1'b0, 1'b1, 1'b1, 8'b00000111, 4'b0011);
gen.send(1'b0, 1'b1, 1'b1, 8'b00000101, 4'b0010);

// RESET WITH READ AND WRITE ENABLED
gen.send(1'b1, 1'b1, 1'b1, 8'b00000111, 4'b0011);

// READ ALL ADDRESSES AFTER RESET
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0001);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0011);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0100);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0101);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0110);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b0111);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1001);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1011);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1100);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1101);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1110);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000101, 4'b1111);

// WRITE ZERO TO ADDRESS 0 AND READ
gen.send(1'b0, 1'b1, 1'b0, 8'b00000000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b0000);

// WRITE MAXIMUM VALUE TO ADDRESS 15 AND READ
gen.send(1'b0, 1'b1, 1'b0, 8'b11111111, 4'b1111);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000111, 4'b1111);

// OVERWRITE ADDRESS 3 MULTIPLE TIMES
gen.send(1'b0, 1'b1, 1'b0, 8'b00001001, 4'b0011);
gen.send(1'b0, 1'b1, 1'b0, 8'b00001101, 4'b0011);
gen.send(1'b0, 1'b1, 1'b0, 8'b00000001, 4'b0011);
gen.send(1'b0, 1'b0, 1'b1, 8'b00001111, 4'b0011);

// CONTINUOUS READ FROM SAME ADDRESS
gen.send(1'b0, 1'b1, 1'b0, 8'b00000010, 4'b0010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00001111, 4'b0010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00001111, 4'b0010);

// RESET
gen.send(1'b1, 1'b0, 1'b0, 8'b11111111, 4'b1111);

// READ AFTER RESET
gen.send(1'b0, 1'b0, 1'b1, 8'b11111111, 4'b0011);

// ADDRESS INDEPENDENCE TEST
gen.send(1'b0, 1'b1, 1'b0, 8'b00001010, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b11111111, 4'b1111);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

// WRITE DIFFERENT DATA PATTERNS
gen.send(1'b0, 1'b1, 1'b0, 8'hAA, 4'b0000);
gen.send(1'b0, 1'b1, 1'b0, 8'hFF, 4'b0001);
gen.send(1'b0, 1'b1, 1'b0, 8'h0F, 4'b0010);
gen.send(1'b0, 1'b1, 1'b0, 8'hF0, 4'b0010);

// READ DIFFERENT DATA PATTERNS
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0001);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0010);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0011);


// WALKING 1 TEST
gen.send(1'b0, 1'b1, 1'b0, 8'b00000001, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b00000010, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b00000100, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b00001000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b00010000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b00100000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b01000000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b10000000, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);


// WALKING 0 TEST
gen.send(1'b0, 1'b1, 1'b0, 8'b11111110, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b11111101, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b11111011, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b11110111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b11101111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b11011111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b10111111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

gen.send(1'b0, 1'b1, 1'b0, 8'b01111111, 4'b0000);
gen.send(1'b0, 1'b0, 1'b1, 8'b00000000, 4'b0000);

endtask

task run();
gen2drv=new();
mon2sb=new();
gen=new(gen2drv);
drv=new(gen2drv,drv_vif);
cov=new();
mon=new(mon2sb, mon_vif, cov);
sb=new(mon2sb);

fork 

begin
// directed testing
directed_test();

//randomization testing
gen.run();

end

drv.run();
mon.run();
sb.run();
join
endtask
endclass
`endif
