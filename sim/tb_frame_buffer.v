`timescale 1ns/1ps


module tb_frame_buffer();

    reg cam_pclk, clk_25, write_enable,reset;
    reg [18:0] write_addr, read_addr;
    reg [15:0] write_data;
    wire [15:0] read_data;

    frame_buffer uut(.clk_25(clk_25), .cam_pclk(cam_pclk), .reset(reset),
                     .write_enable(write_enable), .pix_addr(write_addr),
                     .pix_data(write_data), .read_addr(read_addr), .vga_data(read_data));


    initial begin
    write_enable = 1'b1;

    // #60
    // write_enable = 1'b0;
    end


    initial begin
        $dumpfile("frame_buffer.vcd");
        $dumpvars(0);
    end


    initial begin
        cam_pclk = 1'b0;
        forever #10 cam_pclk = ~cam_pclk;
    end

    initial begin
        clk_25 = 1'b0;
        forever #20 clk_25 = ~clk_25;
    end

    initial begin
        reset = 1'b1;
    end

    initial begin

        #10
        write_addr = 0;
        write_data = 16'h0101;

        #30

         write_addr = 1;
        write_data = 16'h1101;

        #30

         write_addr = 2;
        write_data = 16'hAAAA;

        #30

         write_addr = 3;
        write_data = 16'hFFFF;

    end


    initial begin 
        #40;
        read_addr = 0;

        #20
        read_addr = 1;

        #30
        read_addr = 2;

        #30
        read_addr = 3;

        #100;
        $finish;
    end

endmodule