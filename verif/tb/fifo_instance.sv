`ifndef FIFO_INSTANCE__SV
`define FIFO_INSTANCE__SV

    parameter DEPTH=4;

    wire clk;
    wire rstn;
    wire wr_en;
    wire [`FIFO_DATA_WIDTH-1:0] wr_data;
    wire full;
    wire rd_en;
    wire [`FIFO_DATA_WIDTH-1:0] rd_data;
    wire empty;
    wire [`FIFO_DATA_WIDTH-1:0] reg_rdata;

    fifo_top #(
        .WIDTH(`FIFO_DATA_WIDTH)
    ) fifo_inst (
        .*
    );

`endif