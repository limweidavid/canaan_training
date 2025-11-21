class fifo_base_test extends uvm_test;
    `uvm_component_utils(fifo_base_test)
    
    fifo_env env;
    my_fifo_cb cb;

    function new(string name="fifo_base_test", uvm_component parent=null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Create environment
        env = fifo_env::type_id::create("env", this);

        // create callback
        cb = my_fifo_cb::type_id::create("cb");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        // register callback
        uvm_callbacks#(fifo_driver, fifo_driver_callback)::add(env.agent.drv, cb);
    endfunction

    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_topology();
        `uvm_info(get_type_name(), $sformatf("Verbosity level is set to: %d", get_report_verbosity_level()), UVM_MEDIUM)
        `uvm_info(get_type_name(), "Print all Factory overrides", UVM_MEDIUM)
        uvm_factory::get().print();
    endfunction : end_of_elaboration_phase

    task main_phase(uvm_phase phase);
        `uvm_info (get_type_name(), "Entering fifo base test",UVM_LOW)
        phase.raise_objection(this);

        super.main_phase(phase);

        phase.drop_objection(this);
        `uvm_info (get_type_name(), "Exiting fifo base test",UVM_LOW)
    endtask

    function void final_phase(uvm_phase phase);
        uvm_report_server svr;
        `uvm_info("final_phase", "Entered...",UVM_LOW)
        super.final_phase(phase);

        svr = uvm_report_server::get_server();

        if (svr.get_severity_count(UVM_FATAL) +
            svr.get_severity_count(UVM_ERROR) 
            )
            `uvm_info("final_phase", "SvtTestEpilog: Failed", UVM_LOW)
        else
            `uvm_info("final_phase", "SvtTestEpilog: Passed", UVM_LOW)

        `uvm_info("final_phase", "Exiting...", UVM_LOW)
    endfunction: final_phase


endclass