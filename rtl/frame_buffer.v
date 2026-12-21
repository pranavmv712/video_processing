module frame_buffer#(parameter IMAGE_WIDTH = 640,
                     parameter IMAGE_HEIGHT = 480,
                     parameter ADDR = $clog2(IMAGE_WIDTH*IMAGE_HEIGHT),
                     parameter DATA_WIDTH = 16)
                    (input cam_pclk,
                    input clk_25,
                    input reset,
                    input [DATA_WIDTH-1:0] pix_data,
                    input [ADDR-1:0] pix_addr,
                    input write_enable,
                    input [ADDR-1:0] read_addr,
                    output [DATA_WIDTH-1:0] vga_data);

    reg [DATA_WIDTH-1:0] vga_data_temp;
    assign vga_data = vga_data_temp;



    //RGB565 format is used as each pixel is defined with 16 bit data
    //to represetn to 307200 we need 19 bits
    reg [DATA_WIDTH-1:0] mem [0:(IMAGE_WIDTH*IMAGE_HEIGHT)-1];

    always @(posedge cam_pclk) begin
        if(write_enable)
            mem[pix_addr] <= pix_data;

    end

    always @(posedge clk_25 or negedge reset) begin 
        if(!reset)
            vga_data_temp <= 0;
        else
            vga_data_temp <= mem[read_addr];
    end



endmodule