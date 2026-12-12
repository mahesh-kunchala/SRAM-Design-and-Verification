`ifndef SCOREBOARD_SV
`define SCOREBOARD_SV

`include "transaction.sv"

class scoreboard;
transaction tr;
mailbox #(transaction) mon2sb;

logic [7:0]expected;
logic [7:0] ref_mem[0:15];

int pass=0;
int fail=0;
integer i;

function new(mailbox #(transaction) mon2sb);
this.mon2sb=mon2sb;
endfunction

task run();

    repeat(122) begin
        mon2sb.get(tr);
	tr.display("SCOREBOARD");
        if(tr.rst)
        begin
            for(i=0; i<16; i=i+1)
                ref_mem[i] = 8'b0;

            expected = 8'b0;

            if(tr.dout === expected)
            begin
                pass++;
                $display(" [%0d] | RESET ENABLED | EXPECTED=%0d | ACTUAL=%0d", pass, expected, tr.dout);
            end
            else
            begin
                fail++;
                $display(" [%0d] | RESET ENABLED | EXPECTED=%0d | ACTUAL=%0d", fail, expected, tr.dout);
            end
        end

        else begin
            case({tr.wr,tr.rd})

                2'b00:
                begin
                    expected = 8'b0;

                    if(tr.dout === expected)
                    begin
                        pass++;
                        $display(" [%0d] | WRITE AND READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", pass, expected, tr.dout);
                    end
                    else
                    begin
                        fail++;
                        $display(" [%0d] | WRITE AND READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", fail, expected, tr.dout);
                    end
                end

                2'b10:
                begin
                    ref_mem[tr.addr] = tr.din;
                    pass++;
                   $display(" [%0d] | WRITE ENABLED | EXPECTED=%0d | ACTUAL=%0d", pass, expected, tr.dout);
                end

                2'b01:
                begin
                    expected = ref_mem[tr.addr];

                    if(tr.dout === expected)
                    begin
                        pass++;
                        $display(" [%0d] | READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", pass, expected, tr.dout);
                    end
                    else
                    begin
                        fail++;
                        $display(" [%0d] | READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", fail, expected, tr.dout);
                    end
                end

                2'b11:
                begin
                    if(tr.dout === 8'bxxxxxxxx)
                    begin
                        pass++;
                        $display(" [%0d] | WRITE AND READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", pass, expected, tr.dout);
                    end
                    else
                    begin
                        fail++;
                        $display(" [%0d] | WRITE AND READ ENABLED | EXPECTED=%0d | ACTUAL=%0d", fail, expected, tr.dout);
                    end
                end

            endcase
        end

        $display("--------------------------------------------------");
        $display(" RUNNING PASS COUNT : %0d", pass);
        $display(" RUNNING FAIL COUNT : %0d", fail);
        $display("==================================================");

    end

    $display("\n");
    $display("==================================================");
    $display("              SRAM VERIFICATION SUMMARY");
    $display("==================================================");
    $display(" TOTAL TRANSACTIONS : %0d", pass+fail);
    $display(" TOTAL PASSED       : %0d", pass);
    $display(" TOTAL FAILED       : %0d", fail);
    $display("==================================================");

endtask
endclass
`endif
