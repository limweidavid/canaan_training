`include "fifo_env_define.sv" 

class fifo_sequence_item extends uvm_sequence_item;
    rand bit wr_en;
    rand bit rd_en;
    rand bit [`FIFO_DATA_WIDTH-1:0] wr_data;  // Randomized write data
    bit [`FIFO_DATA_WIDTH-1:0] rd_data;       // Actual read data
    rand int unsigned wr_len = 1;
    rand int unsigned rd_len = 1;
    rand bit use_cb_fifo = 0;
    
    // Add transaction timing information
    time transaction_time;
    
    `uvm_object_utils(fifo_sequence_item)
    
    function new(string name = "fifo_sequence_item");
        super.new(name);
    endfunction
    
    function string convert2string();
        return $sformatf("%s wr_en=%b rd_en=%b wr_data=0x%h rd_data=0x%h",
                         super.convert2string(), wr_en, rd_en, wr_data, rd_data);
    endfunction
endclass
