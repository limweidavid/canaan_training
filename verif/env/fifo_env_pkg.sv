`ifndef FIFO_ENV_PKG__SV
`define FIFO_ENV_PKG__SV

`include "uvm_macros.svh"
`include "fifo_if.sv"

package fifo_env_pkg;

  import uvm_pkg::*;

  `include "fifo_sequence_item.sv"
  `include "fifo_agent_config.sv"
  `include "fifo_sequencer.sv"
  `include "fifo_driver.sv"
  `include "fifo_monitor.sv"
  `include "fifo_agent.sv"

  `include "fifo_reg.sv"
  `include "fifo_reg_adapter.sv"
  `include "fifo_reg_block.sv"

  `include "fifo_scoreboard.sv"
  `include "fifo_env_config.sv"
  `include "fifo_env.sv"

endpackage

`endif