`timescale 1ns/1ps


module tb_pixel_reader();

    reg clk, reset, vga_active;
    reg [9:0] x_cord, y_cord;
    wire [18:0] mem_addr;

    integer i,j;


    pixel_reader uut(.clk_25(clk), .reset(reset), .vga_active(vga_active),
                      .x_cord(x_cord), .y_cord(y_cord), .pix_read_addr(mem_addr));


        always #5 clk = ~clk;

        initial begin

            $dumpfile("pixel_reader.vcd");
            $dumpvars(0);

            clk = 1'b0;

            reset = 1'b0;
            #20
            reset = 1'b1;
            #20

            vga_active = 1'b0;

            for(i=0;i<20;i=i+1) begin
                for(j=0;j<20;j=j+1) begin
                    x_cord = j;
                    y_cord = i;
                    #20;
                end
                #20;
            end

            vga_active = 1'b1;

            for(i=0;i<640;i=i+1) begin
                for(j=0;j<480;j=j+1) begin
                    x_cord = j;
                    y_cord = i;
                    #20;
                end
                #20;
            end

            #20;
            $finish;

        end


endmodule