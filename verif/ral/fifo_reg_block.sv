class fifo_reg_block extends uvm_reg_block;

    fifo_reg reg1;

    `uvm_object_utils(fifo_reg_block)

    function new(string name="fifo_reg_block");
        super.new(name, UVM_NO_COVERAGE);
    endfunction

    virtual function void build();
        reg1 = fifo_reg::type_id::create("reg1");
        reg1.configure(this);
        reg1.build();

        default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
        default_map.add_reg(reg1, 0, "RW");

    endfunction
    
endclass