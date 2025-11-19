`ifndef FIFO_ENV_CONFIG
`define FIFO_ENV_CONFIG

class fifo_env_config extends uvm_object;
    `uvm_object_utils(fifo_env_config)

    fifo_agent_config agt_cfg;

    extern function new (string name="fifo_env_config");

endclass

function fifo_env_config::new(string name="fifo_env_config");
    super.new(name);
    
    agt_cfg = fifo_agent_config::type_id::create("fifo_agent_config");
endfunction

`endif