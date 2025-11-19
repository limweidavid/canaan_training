`include "fifo_env_define.sv"

class fifo_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(fifo_scoreboard)
    
    uvm_analysis_imp #(fifo_sequence_item, fifo_scoreboard) item_collected_export;
    bit [`FIFO_DATA_WIDTH-1:0] expected_data[$];  // Stores expected TX data (FIFO order)
    int write_count = 0;         // Count of write transactions
    int read_count = 0;          // Count of read transactions
    int error_count = 0;         // Count of errors
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        item_collected_export = new("item_collected_export", this);
    endfunction
    
    function void write(fifo_sequence_item trans);        
        // TX (Write): Store expected data
        if (trans.wr_en) begin
            write_count++;
            expected_data.push_back(trans.wr_data);
            `uvm_info("SCORE", $sformatf("TX: Stored 0x%0h (Depth=%0d)", 
                      trans.wr_data, expected_data.size()), UVM_HIGH)
        end
        
        // RX (Read): Compare with expected data
        if (trans.rd_en) begin
            read_count++;
            if (expected_data.size() == 0) begin
                `uvm_error("SCORE", "RX: Read from empty FIFO!");
                error_count++;
            end
            else begin
                bit [`FIFO_DATA_WIDTH-1:0] expected = expected_data.pop_front();
                if (trans.rd_data !== expected) begin
                    `uvm_error("SCORE", 
                        $sformatf("RX: Data corrupt! Expected=0x%0h, Actual=0x%0h", 
                        expected, trans.rd_data));
                    error_count++;
                end
                else begin
                    `uvm_info("SCORE", 
                        $sformatf("RX: Data OK! Expected=0x%0h, Actual=0x%0h", 
                        expected, trans.rd_data), UVM_LOW)
                end
            end
        end
    endfunction
    
    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("SCORE", $sformatf("FINAL: %0d Writes, %0d Reads, %0d Errors, %0d Unread", 
                  write_count, 
                  read_count, 
                  error_count,
                  expected_data.size()), 
                  UVM_LOW)
    endfunction
endclass