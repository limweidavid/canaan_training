module top (
    input  logic clk,
    input  logic rstn,
    input logic iso_en,

    // input logic VDD,
    // input logic VSS,

    input  logic in_cmd,     // AON → SW
    input logic save,
    input logic restore,
    output logic sw_status   // SW → AON
    
);

    logic sw_power_good;
    logic sw_status_int;
    logic in_cmd_int;

    logic ret_en;           // Retention save control
    // logic iso_en;           // Isolation enable
    logic mux_sel;          // Power mux select
    logic sw_status_muxed;

    logic isol_op_raw;
    logic isol_op;

    // SW block
    sw_block u_sw_block (
        .clk(clk),
        .rstn(rstn),
        .in_cmd(in_cmd_int),
        .save(save),
        .restore(restore),
        .sw_status(sw_status_int),
        .isol_op_raw(isol_op_raw)
    );

    // Output to AON logic
    assign sw_status = mux_sel ? sw_status_int : 1 'b0;
    assign in_cmd_int = in_cmd;
    assign isol_op = isol_op_raw;

endmodule