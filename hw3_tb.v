`timescale 1ns / 1ps

module hw3_tb;

    reg clk;
    reg rst;
	reg but_l,but_r;
    wire [7:0] led_o;

    // === 實例化頂層模組 ===
    hw3 UUT ( 
	.clk(clk),     
    .rst(rst),  
	.but_l(but_l),
    .but_r(but_r),
    .led_o(led_o)
	);

    // === 產生時鐘訊號 ===
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  
    end

    
    initial begin
	
        rst = 0;
		but_l =0;
		but_r =0;
        rst = 1;
		
		#10 rst = 0;
		#10 but_l =1;
		#10 but_l =0;
		#135 but_r =1;
		#10 but_r =0;
		
		#125 but_l =1;
		#10 but_l =0;
		#10 but_r =1;
		#10 but_r =0;
		#20 but_l =1;
		#10 but_l =0;
		#125 but_r =1;
		#10 but_r =0;
		#10 but_l =1;
		#10 but_l =0;
		#125 but_r =1;
		#10 but_r =0;
		
		
	end
	
endmodule