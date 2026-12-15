`timescale 1ns/1ps

module tb_clock_div();

    reg clk, reset;
    wire clk_25;

    clock_div uut(clk, reset, clk_25);


    initial begin

        $dumpfile("clock.vcd");
        $dumpvars(0);
        clk = 1'b0;
        reset = 1'b1;
        #10
        reset = 1'b0;
        #10 
        reset = 1'b1;

        #100;
        $finish;
    end

    always #5 clk = ~clk;

endmodule