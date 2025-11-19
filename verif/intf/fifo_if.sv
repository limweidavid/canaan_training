`include "fifo_env_define.sv"

interface fifo_if #(parameter WIDTH=`FIFO_DATA_WIDTH) (input bit clk);
    logic rstn;
    logic wr_en;
    logic rd_en;
    logic [`FIFO_DATA_WIDTH-1:0] wr_data;
    logic [`FIFO_DATA_WIDTH-1:0] rd_data;
    logic full;
    logic empty;
endinterface