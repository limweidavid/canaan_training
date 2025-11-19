`ifndef FIFO_TB_COMMON__SV
`define FIFO_TB_COMMON__SV

    logic tb_clk = 0;
    logic tb_rstn = 0;
    
    // Clock generation
    always #5 tb_clk = ~tb_clk;
    
    // Reset generation
    initial #10ns tb_rstn = 1;

    // vif assignment
    fifo_if fifo_if_inst (
        .clk(tb_clk)
    );

    assign fifo_if_inst.rstn = tb_rstn;
    assign `FIFO_TOP.clk = tb_clk;
    assign `FIFO_TOP.rstn = tb_rstn;

    assign `FIFO_TOP.wr_en = fifo_if_inst.wr_en;
    assign `FIFO_TOP.wr_data = fifo_if_inst.wr_data;
    assign fifo_if_inst.full = `FIFO_TOP.full;
    assign `FIFO_TOP.rd_en = fifo_if_inst.rd_en;
    assign fifo_if_inst.rd_data = `FIFO_TOP.rd_data;
    assign fifo_if_inst.empty = `FIFO_TOP.empty;

    initial begin
        uvm_config_db#(virtual fifo_if)::set(uvm_root::get(), "*", "vif", fifo_if_inst);
    end

`endif