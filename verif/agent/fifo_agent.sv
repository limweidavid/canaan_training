
`include "fifo_env_define.sv"

class fifo_agent extends uvm_agent;
  `uvm_component_utils(fifo_agent)

  fifo_driver drv;
  fifo_sequencer seqr;
  fifo_monitor mon;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (get_is_active() == UVM_ACTIVE) begin
      drv = fifo_driver::type_id::create("drv", this);
      seqr = fifo_sequencer::type_id::create("seqr", this);
    end

    mon = fifo_monitor::type_id::create("mon", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    if (get_is_active() == UVM_ACTIVE) begin
      drv.seq_item_port.connect(seqr.seq_item_export);
    end
  endfunction

endclass
