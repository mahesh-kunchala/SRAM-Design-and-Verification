`ifndef TEST_SV
`define TEST_SV

`include "environment.sv"

class base_test;
environment env;

virtual s_inf.DRIVER drv_vif;
virtual s_inf.MONITOR mon_vif;

function new(virtual s_inf.DRIVER drv_vif , virtual s_inf.MONITOR mon_vif);
this.drv_vif=drv_vif;
this.mon_vif=mon_vif;
endfunction

task run();
env=new(drv_vif, mon_vif);
env.run();
endtask
endclass
`endif
