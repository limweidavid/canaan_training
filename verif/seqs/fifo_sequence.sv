`ifndef FIFO_SEQUENCE__SV
`define FIFO_SEQUENCE__SV

class fifo_sequence extends uvm_sequence #(fifo_sequence_item);
    `uvm_object_utils(fifo_sequence)
    
    int num_wr = 1;
    int num_rd = 1;

    function new(string name = "fifo_sequence");
        super.new(name);
    endfunction

    task body();
        fifo_sequence_item wr_req;
        fifo_sequence_item rd_req;

        // Write 5 transactions
        repeat (num_wr) begin
             wr_req = fifo_sequence_item::type_id::create("wr_req");   
            // wr_req.wr_en = 1;
            // wr_req.rd_en = 0;
            assert(wr_req.randomize() with {wr_en == 1; rd_en == 0; wr_len == 4; use_cb_fifo == 1;});
            `uvm_info("SEQ", $sformatf("Generating write transaction: %s", wr_req.convert2string()), UVM_HIGH)
            start_item(wr_req);
            finish_item(wr_req);
        end

        // Read 5 transactions
        repeat (num_rd) begin
            rd_req = fifo_sequence_item::type_id::create("rd_req");
            // rd_req.rd_en = 1;
            // rd_req.wr_en = 0;
            assert(rd_req.randomize() with {rd_en == 1; wr_en == 0; rd_len == 4; use_cb_fifo == 1;});
            `uvm_info("SEQ", $sformatf("Generating read transaction"), UVM_HIGH)
            start_item(rd_req);
            finish_item(rd_req);
        end

        // Alternative using `uvm_do macro
        // repeat (5) begin
        //    `uvm_do_with(req, {wr_en == 1; rd_en == 0;})
        // end
        // repeat (5) begin
        //    `uvm_do_with(req, {rd_en == 1; wr_en == 0;})
        // end

        #40ns;
    endtask
endclass

`endif