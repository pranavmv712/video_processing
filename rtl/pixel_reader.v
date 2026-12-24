module pixel_reader#()(input clk_25,
                       input reset,
                       input [9:0] x_cord,
                       input [9:0] y_cord,
                       input vga_active,
                       output [18:0] pix_read_addr);

    reg [18:0] pix_r_temp;
    assign pix_read_addr = pix_r_temp;


    always @(posedge clk_25 or negedge reset) begin
        if(!reset)
            pix_r_temp <= 0;
        else if(vga_active) begin

            pix_r_temp <= (y_cord<<9)+(y_cord<<7)+x_cord;

        end
    end


endmodule