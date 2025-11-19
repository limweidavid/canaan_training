`include "fifo_env_define.sv"

class fifo_agent_config extends uvm_object;
    `uvm_object_utils(fifo_agent_config)

    // Virtual interface handle
    virtual fifo_if#(`FIFO_DATA_WIDTH) vif;

    // Agent configuration knobs
    uvm_active_passive_enum is_active = UVM_ACTIVE;
    bit enable_coverage = 0;
    bit enable_scoreboard = 1;
    bit has_functional_coverage = 0;

    // Timing controls
    int clock_period = 10;  // in ns
    int reset_duration = 20; // in ns

    // Driver/Monitor configuration
    int min_idle_cycles = 1;
    int max_idle_cycles = 5;

    function new(string name = "fifo_agent_config");
        super.new(name);
        configure_agent();
    endfunction

    // Convenience function to set virtual interface
    function void set_interface(virtual fifo_if#(`FIFO_DATA_WIDTH) vif);
        this.vif = vif;
    endfunction

    function void configure_agent();
        // Default active agent
        this.is_active = UVM_ACTIVE;

    endfunction

endclass