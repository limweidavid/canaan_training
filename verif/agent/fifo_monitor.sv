`include "fifo_env_define.sv"

class fifo_monitor extends uvm_monitor;
    `uvm_component_utils(fifo_monitor)
    
    virtual fifo_if#(`FIFO_DATA_WIDTH) vif;
    uvm_analysis_port #(fifo_sequence_item) item_collected_port;
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        item_collected_port = new("item_collected_port", this);
        if (!uvm_config_db#(virtual fifo_if#(`FIFO_DATA_WIDTH))::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", "Virtual interface not found for monitor")
    endfunction
    
   task run_phase(uvm_phase phase);
    fifo_sequence_item trans;
   
    bit [1:0] prev_rd_en ; 
   
    forever begin
        @(posedge vif.clk);

        // Write monitoring
        if (vif.wr_en && !vif.full) begin
            trans = fifo_sequence_item::type_id::create("trans");
            trans.wr_en = 1;
            trans.wr_data = vif.wr_data;
            item_collected_port.write(trans);
            `uvm_info("MON", $sformatf("TX@%0t: Wrote 0x%0h", $time, trans.wr_data), UVM_HIGH)
            
        end

        // Read monitoring
        if (prev_rd_en) begin
            trans = fifo_sequence_item::type_id::create("trans");
            trans.rd_en = 1;
            trans.rd_data = vif.rd_data;    
            item_collected_port.write(trans);
            `uvm_info("MON", $sformatf("CAPTURED@%0t: 0x%0h", $time, trans.rd_data), UVM_MEDIUM)
            
          
        end
        prev_rd_en = (vif.rd_en && !vif.empty);
        //here set prev_rd_en = 0 ;
        
        
        
    end
endtask
endclass


