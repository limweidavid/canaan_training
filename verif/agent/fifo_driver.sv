`include "fifo_env_define.sv"

class fifo_driver extends uvm_driver #(fifo_sequence_item);
    `uvm_component_utils(fifo_driver)
    `uvm_register_cb(fifo_driver, fifo_driver_callback)

    virtual fifo_if#(`FIFO_DATA_WIDTH) vif;

    function new(string name, uvm_component parent); 
        super.new(name, parent); 
    endfunction

    function void build_phase(uvm_phase phase); 
        super.build_phase(phase); 
        if (!uvm_config_db#(virtual fifo_if#(`FIFO_DATA_WIDTH))::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "Virtual interface not found in config DB")
    endfunction

    task reset_phase(uvm_phase phase);
        // init without x prop
        vif.wr_en <= 0;
        vif.rd_en <= 0;
        vif.wr_data <= 0;// 'x;
    endtask

   task main_phase(uvm_phase phase);
    fifo_sequence_item req;
    bit[`FIFO_DATA_WIDTH-1:0]           data;  

    forever begin
        wait(vif.rstn == 1);
        
        seq_item_port.get_next_item(req); // blocking

        if (req.wr_en) begin
            repeat (req.wr_len) begin
                data = {$urandom(), $urandom()}[`FIFO_DATA_WIDTH-1:0]; 
                if (req.use_cb_fifo) begin
                    `uvm_do_callbacks(fifo_driver, fifo_driver_callback, pre_drive_write(data,req))
                end else begin
                    @(posedge vif.clk);
                    vif.wr_en   <= 1;
                    vif.wr_data <= data;
                end            
            end
            @(posedge vif.clk);
            vif.wr_en <= 0;
            vif.wr_data <= 0 ;
           
        end
        
        if (req.rd_en) begin
            repeat (req.rd_len) begin
                if (req.use_cb_fifo) begin
                    `uvm_do_callbacks(fifo_driver, fifo_driver_callback, pre_drive_read(req.rd_data,req))
                end else begin
                    @(posedge vif.clk);
                    vif.rd_en <= 1;
                end
            end
            @(posedge vif.clk);
            vif.rd_en <= 0;
            // vif.rd_data <= 0;
        end

        seq_item_port.item_done();
    end
    
endtask

endclass
