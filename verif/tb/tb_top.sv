`include "uvm_macros.svh"
`include "fifo_env_define.sv" 

import uvm_pkg::*;

`include "fifo_test_pkg.sv"
import fifo_test_pkg::*;

module tb_top;

    `include "fifo_instance.sv"
    `include "fifo_tb_common.sv"
    
    initial begin
        run_test();
    end
    
    initial begin
        // Enable waveform dumping
        if ($test$plusargs("DUMP_OFF")) begin
            $display("fsdb_dump_off");
            $fsdbDumpoff();
        end
        else begin
            $fsdbDumpvars();
            $fsdbAutoSwitchDumpfile(300000, "test.fsdb", 50);
            $fsdbDumpon();
            $fsdbDumpSVA(0,tb_top);
        end
        
        // Print topology for debug
        uvm_top.print_topology();
    end
    
    // Simulation timeout
    //initial begin
    //    #1ms;
    //    $display("Error: Simulation timeout!");
    //    $finish;
    //end
endmodule