module sw_block(
    input  logic clk,
    input  logic rstn,
    input  logic in_cmd,

    input logic VDD_SW,

    input logic save,
    input logic restore,
    output logic sw_status,
    output logic isol_op_raw
);

    logic [3:0] state_reg;   // Retention register controlled by UPF

    always_ff @(posedge clk or negedge rstn) begin
        if(!rstn) begin
            state_reg <= 4'h0;
            isol_op_raw <= 1'b0;
        end
        else begin
            state_reg <= state_reg + in_cmd;
            isol_op_raw <= ~isol_op_raw;
        end
    end

    assign sw_status = (state_reg == 4'hF);

endmodule