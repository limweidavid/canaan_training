class fifo_reg_adapter extends uvm_reg_adapter;

    `uvm_object_utils(fifo_reg_adapter)

    function new(string name="fifo_reg_adapter");
        super.new(name);
        supports_byte_enable = 0;
    endfunction

    virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
        fifo_sequence_item req = fifo_sequence_item::type_id::create("req");

        if (rw.kind == UVM_WRITE) begin
            req.wr_en = 1;
            req.rd_en = 0;
            req.wr_data = rw.data;
            req.wr_len = 1; // ral is single beat
        end
        else begin // UVM_READ
            req.wr_en = 0;
            req.rd_en = 1;
            req.rd_len = 1;
        end

        // tweak driver behaviour to get rdata
        req.is_ral = 1;

        return req;
    endfunction

    virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
        fifo_sequence_item rsp;
        if (!$cast(rsp, bus_item))
            `uvm_fatal("CAST", "Failed to cast bus item to fifo_sequence_item");

        rw.kind = rsp.rd_en ? UVM_READ : UVM_WRITE;

        if (rw.kind == UVM_READ)
            rw.data = rsp.rd_data;
    endfunction

endclass