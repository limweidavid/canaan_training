`include "fifo_env_define.sv"

class fifo_driver extends uvm_driver #(fifo_sequence_item);
    `uvm_component_utils(fifo_driver)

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

    forever begin
        wait(vif.rstn == 1);
        
        seq_item_port.get_next_item(req); // blocking

        if (req.wr_en) begin
            repeat (req.wr_len) begin
                @(posedge vif.clk);
                vif.wr_en   <= 1;
                if (req.is_ral)
                    vif.wr_data <= req.wr_data;
                else
                    vif.wr_data <= {$urandom(), $urandom()}[`FIFO_DATA_WIDTH-1:0]; 
            end
            @(posedge vif.clk);
            vif.wr_en <= 0;
            vif.wr_data <= 0 ;
           
        end
        
        if (req.rd_en) begin
            if (req.is_ral) begin
                @(posedge vif.clk);
                vif.rd_en <= 1;
                @(posedge vif.clk);
                vif.rd_en <= 0;
                @(negedge vif.clk);
                req.rd_data = vif.rd_data;
            end
            else begin
                repeat (req.rd_len) begin
                    @(posedge vif.clk);
                    vif.rd_en <= 1;
                end
                @(posedge vif.clk);
                vif.rd_en <= 0;
                // vif.rd_data <= 0;
            end
        end

        seq_item_port.item_done(req);
    end
    
endtask

endclass
