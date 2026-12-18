`timescale 1ns/1ps


module tb_vga_controller();


    reg clk, reset;
    wire hsync, vsync, active;
    wire [9:0] x,y;

    vga_controller uut(.clk(clk), .reset(reset), .hsync(hsync), .vsync(vsync),
                       .active(active), .x(x), .y(y));


    initial begin

        $dumpfile("vga_cont.vcd");
        $dumpvars(0);

        clk = 1'b0;
        reset = 1'b1;
        #10;
        reset = 1'b0;

        #10

        reset = 1'b1;

        #840010;
        $finish;
    end

    always #1 clk = ~clk;


endmodule