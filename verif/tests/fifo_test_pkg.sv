`ifndef FIFO_TEST_PKG__SV
`define FIFO_TEST_PKG__SV

`include "uvm_macros.svh"
`include "fifo_env_pkg.sv"

package fifo_test_pkg;
    import uvm_pkg::*;
    import fifo_env_pkg::*;

    // sequences
    `include "fifo_sequence.sv"
    `include "fifo_ral_sequence.sv"

    // tests
    `include "fifo_base_test.sv"
    `include "fifo_txrx_test.sv"
    `include "fifo_txrx_ral_test.sv"

endpackage
`endif
