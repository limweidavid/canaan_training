class fifo_txrx_ral_test extends fifo_base_test;
    `uvm_component_utils(fifo_txrx_ral_test)

    fifo_ral_sequence seq;

    function new(string name = "fifo_txrx_ral_test", uvm_component parent = null);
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
        seq = fifo_ral_sequence::type_id::create("seq");
        seq.ral = env.reg_block;
        seq.start(env.agent.seqr);

        phase.phase_done.set_drain_time(this, 100ns); // for scoreboard to recognize read

        phase.drop_objection(this);
        `uvm_info (get_type_name(), "Exiting fifo txrx test",UVM_LOW)
    endtask

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
    endfunction
endclass