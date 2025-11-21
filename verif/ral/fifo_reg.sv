class fifo_reg extends uvm_reg;
    `uvm_object_utils(fifo_reg);

    uvm_reg_field data;

    function new(string name="fifo_reg");
        super.new(name, `FIFO_DATA_WIDTH, UVM_NO_COVERAGE);
    endfunction

    virtual function void build();
        data = uvm_reg_field::type_id::create("data");
        data.configure(
            this,               // parent register
            `FIFO_DATA_WIDTH,   // field width
            0,                  // lsb position
            "RW",               // access
            0,                  // volatile
            0,                  // reset value
            1,                  // has reset
            1,                  // is random
            1                   // individually accessible
        );

    endfunction

endclass