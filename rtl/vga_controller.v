module vga_controller(input clk,
                      input reset,
                      output hsync,
                      output vsync,
                      output [9:0] x,
                      output [9:0] y,
                      output active,
                      output h_blank,
                      output v_blank );


    // values are given based on standard vga timings

    localparam H_TOTAL = 800 ;
    localparam H_ACTIVE = 640;
    localparam H_FP = 16;
    localparam H_BP = 48;
    localparam H_SYNC = 96;

    localparam V_TOTAL = 525 ;
    localparam V_ACTIVE = 480;
    localparam V_FP = 10;
    localparam V_BP = 33;
    localparam V_SYNC = 2;

    reg [9:0] x_temp, y_temp;
    // reg active_temp, hb_temp, vb_temp;
    // assign active =  active_temp;
    // assign h_blank = hb_temp;
    // assign v_blank = vb_temp;
    assign x = x_temp;
    assign y = y_temp;


    assign hsync = (x_temp<(H_ACTIVE+H_FP))|(x_temp>=(H_ACTIVE+H_FP+H_SYNC));
    assign vsync = (y_temp<(V_ACTIVE+V_FP))|(y_temp>=(V_ACTIVE+V_FP+V_SYNC));

    assign active = (x_temp<H_ACTIVE)&(y_temp<V_ACTIVE);

    //horizontal blank and vertical blank are active during the 
    //..period where T = Tfp+Tbp+Tsync

    assign h_blank = x>=H_ACTIVE;
    assign v_blank = y>=V_ACTIVE;

    //need to calculate the pixel position based on the clock signal
    //to count till 680 need 10 bits
    //to count till 525 need 10 bits
    //The postion of the pixel in vertical and horizontal are given as the output of the module

    always @(posedge clk or negedge reset) begin
        if(!reset)begin
            x_temp <= 10'd0;
            y_temp <= 10'd0;
        end
        else begin
            if(x_temp < (H_TOTAL)-1)begin
                x_temp <= x_temp+1'b1;
            end
            else begin
                x_temp <= 10'd0;
                if(y_temp <(V_TOTAL)-1) begin
                    y_temp <= y_temp + 1'b1;
                end
                else 
                    y_temp <= 10'd0;
        end

    end
    end
    






endmodule
