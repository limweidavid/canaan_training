

module tb_top;

    import UPF::*;
    logic clk;
    logic rstn;
    logic iso_en;

    logic in_cmd;
    logic sw_status;
    logic save, restore;


    // Instantiate DUT
    top dut (
        .clk(clk),
        .rstn(rstn),
        .iso_en(iso_en),
        .in_cmd(in_cmd),
        .sw_status(sw_status),
        .save(save),
        .restore(restore)

        // .VDD(1'b1),
        // .VSS(1'b0)
    );

    // Clock generation
    initial begin
        clk = 0;
        save = 0;
        restore = 0;
        forever #5 clk = ~clk;
    end


    always @(posedge clk) begin
        in_cmd = $urandom_range(0,1);
    end
    // Stimulus
    initial begin
        rstn = 0;
        dut.sw_power_good = 1;   // Power ON initially
        in_cmd = 0;
        iso_en = 0;
        #20 rstn = 1;

        //save 
        @(posedge clk);
        save = 1;
        #10 save = 0;

        $display("=== POWER OFF ===");
        dut.sw_power_good = 0;   // Power OFF domain
        repeat(5) @(posedge clk);

        $display("=== POWER ON ===");
        dut.sw_power_good = 1;   // Power ON again

        //restore
        @(posedge clk);
        restore = 1;
        #10 restore = 0;
        
        // =================== Isolation
        // clamp
        repeat(2) @(posedge clk);
        iso_en = 1;
        // release
        repeat(2) @(posedge clk);
        iso_en = 0;

        // clamp before reset/corruption
        repeat(5) @(posedge clk);
        iso_en = 1;
        @(posedge clk);
        force dut.u_sw_block.isol_op_raw = 1'bx;
        
        //release
        @(posedge clk);
        force dut.u_sw_block.isol_op_raw = 1'b0;
        repeat(5) @(posedge clk);
        release dut.u_sw_block.isol_op_raw;
        iso_en = 0;

        // reset/corruption before clamp
        repeat(5) @(posedge clk);
        force dut.u_sw_block.isol_op_raw = 1'bx;
        @(posedge clk);
        iso_en = 1;

        //release
        @(posedge clk);
        force dut.u_sw_block.isol_op_raw = 1'b0;
        @(posedge clk);
        release dut.u_sw_block.isol_op_raw;
        iso_en = 0;

        // Retention
        //save reset signal
        repeat(20) @(posedge clk);
        rstn = 0;
        @(posedge clk);
        rstn = 1;
        save = 1;
        #10 save = 0;
        //restore reset signal
        repeat(20) @(posedge clk);
        restore = 1;
        #10 restore = 0;



        $finish;
    end

    initial begin
        #1
        $fsdbDumpfile("waves.fsdb");        // name of FSDB file
        $fsdbDumpvars(0, tb_top);
        
    end

endmodule
