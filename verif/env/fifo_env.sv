`ifndef FIFO_ENV__SV
`define FIFO_ENV__SV

class fifo_env extends uvm_env; 
    `uvm_component_utils(fifo_env)  

    fifo_agent agent;
    fifo_scoreboard scb;

    fifo_env_config env_cfg;
    
    function new(string name = "fifo_env", uvm_component parent = null);
        super.new(name, parent); 
    endfunction
    
    function void build_phase(uvm_phase phase); 
        super.build_phase(phase);
        env_cfg = fifo_env_config::type_id::create("env_cfg");
        agent = fifo_agent::type_id::create("agent", this);
        scb = fifo_scoreboard::type_id::create("scb", this);

        `uvm_info(get_type_name(), $psprintf("print env_cfg: \n %s", env_cfg.sprint()), UVM_LOW)
        `uvm_info(get_type_name(), $psprintf("print agt_cfg: \n %s", env_cfg.agt_cfg.sprint()), UVM_LOW)

        uvm_config_db#(fifo_agent_config)::set(this, "agent", "agent_cfg", env_cfg.agt_cfg);

    endfunction

    function void connect_phase(uvm_phase phase); 
        super.connect_phase(phase);
        agent.mon.item_collected_port.connect(scb.item_collected_export);
    endfunction 
endclass

`endif