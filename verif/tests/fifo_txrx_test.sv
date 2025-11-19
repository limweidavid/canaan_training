class fifo_txrx_test extends fifo_base_test;
    `uvm_component_utils(fifo_txrx_test)

    fifo_sequence seq;

    function new(string name = "fifo_txrx_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

    task main_phase(uvm_phase phase);
        `uvm_info (get_type_name(), "Entering fifo txrx test",UVM_LOW)
        phase.raise_objection(this);

        super.main_phase(phase);
        
        // Create and start sequence
        seq = fifo_sequence::type_id::create("seq");
        seq.num_wr = 1;
        seq.num_rd = 1;
        seq.start(env.agent.seqr);
        
        phase.drop_objection(this);
        `uvm_info (get_type_name(), "Exiting fifo txrx test",UVM_LOW)
    endtask

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
    endfunction
endclass