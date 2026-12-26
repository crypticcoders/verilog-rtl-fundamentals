`timescale 1ns/1ps

module tb_jk_ff;
    reg  clk = 0;
    reg  rst_n;
    reg  j, k;
    wire q, q_bar;

    jk_ff dut (
        .clk(clk),
        .rst_n(rst_n),
        .j(j),
        .k(k),
        .q(q),
        .q_bar(q_bar)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("jk_ff.vcd");
        $dumpvars(0, tb_jk_ff);

        rst_n = 0; j = 0; k = 0;
        #12;
        rst_n = 1;
        $display("Time=%0t | Async Reset -> q=%b", $time, q);

        @(negedge clk); j = 1; k = 0;
        @(posedge clk); #1;
        $display("Time=%0t | SET (1,0)   -> q=%b", $time, q);

        @(negedge clk); j = 0; k = 0;
        @(posedge clk); #1;
        $display("Time=%0t | HOLD (0,0)  -> q=%b", $time, q);

        @(negedge clk); j = 1; k = 1;
        @(posedge clk); #1;
        $display("Time=%0t | TOGGLE (1,1)-> q=%b", $time, q);

        @(negedge clk); j = 1; k = 1;
        @(posedge clk); #1;
        $display("Time=%0t | TOGGLE (1,1)-> q=%b", $time, q);

        @(negedge clk); j = 0; k = 1;
        @(posedge clk); #1;
        $display("Time=%0t | RESET (0,1) -> q=%b", $time, q);

        #10;
        $finish;
    end
endmodule
