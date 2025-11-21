class fifo_ral_sequence extends uvm_sequence;

    `uvm_object_utils(fifo_ral_sequence)

    fifo_reg_block ral;   // handle passed in from test

    function new(string name="fifo_ral_sequence");
        super.new(name);
    endfunction

    task body();
        uvm_status_e      status;
        uvm_reg_data_t    data;

        // write
        `uvm_info("RAL_SEQ", "RAL WRITE: Writing 'hA5A5_5A5A to fifo_data", UVM_LOW)
        ral.reg1.data.write(status, 32'hA5A5_5A5A);

        // read
        ral.reg1.data.read(status, data);
        `uvm_info("RAL_SEQ", $sformatf("RAL READ: Received value: 0x%0h", data), UVM_LOW)

        if (data !== 32'hA5A5_5A5A)
            `uvm_error(get_type_name(), $sformatf("exp: 0x%0x, act: 0x%0x", 32'hA5A5_5A5A, data))
    endtask

endclass
