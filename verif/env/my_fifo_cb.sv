class my_fifo_cb extends fifo_driver_callback;
    `uvm_object_utils(my_fifo_cb)

    bit [`FIFO_DATA_WIDTH-1:0] cb_fifo[$];

    function new(string name="my_fifo_cb");
        super.new(name); 
    endfunction

    virtual function void pre_drive_write(
        ref bit [`FIFO_DATA_WIDTH-1:0] data, fifo_sequence_item req
    );
        // custom data generator
        //if (req.addr == 8'hAA)
        //  data = 8'h5A;
        //else
        //  data = $random;  // or load from file, etc.

        if (req.use_cb_fifo) begin
            cb_fifo.push_back(data);
            `uvm_info("MY_CB", $sformatf("cb_fifo pushback 0x%0x", data), UVM_MEDIUM)
        end else begin
            `uvm_info("MY_CB", $sformatf("cb_fifo not used, data to rtl = 0x%0x", data), UVM_MEDIUM)
        end

        //`uvm_info("MY_CB", $sformatf("Callback modified data=%0h", data), UVM_MEDIUM)
    endfunction

    virtual function void pre_drive_read(
        ref bit [`FIFO_DATA_WIDTH-1:0] data, fifo_sequence_item req
    );
        if (req.use_cb_fifo) begin
            data = cb_fifo.pop_front();
            `uvm_info("MY_CB", $sformatf("cb_fifo popfront 0x%0x", data), UVM_MEDIUM)
        end else begin
            `uvm_info("MY_CB", $sformatf("cb fifo not used, data from rtl directly"), UVM_MEDIUM)
        end
    endfunction

endclass
