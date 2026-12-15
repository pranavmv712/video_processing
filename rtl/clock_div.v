module clock_div (input clk,
                  input reset,
                  output clk_25);

    reg clk_50_t;
    assign clk_25 = clk_50_t;

    always @(posedge clk or negedge reset) begin
        if(!reset)
            clk_50_t <= 1'b0;
        else
            clk_50_t <= ~clk_50_t; 
        
    end

endmodule