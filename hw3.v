`timescale 1ns / 1ps

module hw3( 
	input clk,     
    input rst,  
	input but_l,
    input but_r,
    output [7:0] led_o
	);

	wire slow_clk;
	wire [2:0] state;
	wire [7:0] led;
	wire [3:0] scor_l,scor_r;
	
	clk_divider U_div(
		.clk(clk),
		.rst(rst),
		.slow_clk(slow_clk)
	);
	
	FSM U_FSM(
		.clk(clk),
		.rst(rst),
		.led(led),
		.but_r(but_r),
		.but_l(but_l),
		.state(state)
	);
	
	
	ledtt u_ledtt(
		.clk(slow_clk),
		.rst(rst),
		.state(state),
		.led(led),
		.led_o(led_o),
		.scor_l(scor_l),
		.scor_r(scor_r)
	);
	counter u_counter(
		.clk(clk),
		.rst(rst),
		.state(state),
		.scor_l(scor_l),
		.scor_r(scor_r)
	);

endmodule

module FSM (input clk,rst,but_r,but_l,[2:0]led,
			output reg [2:0] state
			);

	
	
	parameter s0=3'd0,
			  s1=3'd1,
			  s2=3'd2,
			  s3=3'd3;
	
	
	always@(posedge clk or posedge rst) begin
		
		if(rst) 
			state<=s2;
		else if(state==s0) begin
		    if((led==7&&but_r==0)||(led!=7&&but_r==1))
				state<=s2;
			else if(led==7&&but_r==1)
				state<=s1;
		end
		else if(state==s1)begin
			if(led==0&&but_l==1)
				state<=s0;
			else if((led==0&&but_l==0)||(led!=0&&but_l==1))
				state<=s3;
		end
		else if(state==s2)
			if(but_l==1)
				state<=s0;
		else if(state==s3)
			if(but_r==1)
				state<=s1;
	end
	
endmodule

module ledtt(input clk,
				   rst,
				   [2:0]state,
				   [3:0]scor_l,
				   [3:0]scor_r,
			 output reg [2:0] led,
             output reg [7:0] led_o
);
	parameter s0=3'd0,
			  s1=3'd1,
			  s2=3'd2,
			  s3=3'd3;
			  
	always @(posedge clk or posedge rst) begin
		
		if(rst)
			led<=7;
		else if(state==s0)
			led<=led+1;
		else if(state==s1)
			led<=led-1;
		else if(state==s2)
			led<=0;
		else if(state==s3)
			led<=7;
	end
	always @(*) begin
		if(rst)
			led_o = 8'b0;
		else if(state==s0 || state==s1)
			case(led)
				3'd0: led_o = 8'b10000000;
				3'd1: led_o = 8'b01000000;
				3'd2: led_o = 8'b00100000;
				3'd3: led_o = 8'b00010000;
				3'd4: led_o = 8'b00001000;
				3'd5: led_o = 8'b00000100;
				3'd6: led_o = 8'b00000010;
				3'd7: led_o = 8'b00000001;
		endcase
		else if(state==s2 || state==s3)
			led_o={scor_l,scor_r};
	end
endmodule

module counter(
		       input clk,rst,[2:0] state,
			   output reg [3:0]scor_l,scor_r
			   
			   
				);
	reg cnt=1'd0;
	parameter s0=3'd0,
			  s1=3'd1,
			  s2=3'd2,
			  s3=3'd3;
	
	always@(*) begin
		if(rst) begin
			scor_l=4'd0;
			scor_r=4'd0;
		end
		else if(state==s2 && cnt) begin
			scor_l=scor_l+1;
			cnt=0;
		end
		else if(state==s3 && cnt) begin
			scor_r=scor_r+1;
			cnt=0;
		end
		else if(state==s0 || state==s1)
			cnt=1;
	end
endmodule

module clk_divider(
    input wire clk,
    input wire rst,
    output  slow_clk
);

	reg [28:0] counter;
	
	assign slow_clk = counter[0];
	
	always @(posedge clk or posedge rst) begin
		if (rst) begin
			counter <= 0;
			
		end else begin
			counter <= counter + 1;
			
		end
	end
endmodule
	