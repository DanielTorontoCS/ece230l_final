//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

wire c1, c2, c3, c4, c5, c6;

dff d0 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1]) & ~state[0]),
	.Default(1'b0),
	.Q(c1)
);

dff d1 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1] | state[0]) & (~state[0] ^ state[1])),
	.Default(1'b0),
	.Q(c2)
);

dff d2 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1] | state[0]) & ((~state[0] & ~state[1]) ^ state[2])),
	.Default(1'b0),
	.Q(c3)
);

dff d3 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1] | state[0]) & ((~state[0] & ~state[1] & ~state[2]) ^ state[3])),
	.Default(1'b0),
	.Q(c4)
);

dff d4 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1] | state[0]) & ((~state[0] & ~state[1] & ~state[2] & ~state[3]) ^ state[4])),
	.Default(1'b0),
	.Q(c5)
);

dff d5 (
	.clk(clk & en),
	.rst(rst),
	.D((state[5] | state[4] | state[3] | state[2] | state[1] | state[0]) & ((~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]) ^ state[5])),
	.Default(1'b0),
	.Q(c6)
);

assign state[0] = load ? load_value[0] : c1;
assign state[1] = load ? load_value[1] : c2;
assign state[2] = load ? load_value[2] : c3;
assign state[3] = load ? load_value[3] : c4;
assign state[4] = load ? load_value[4] : c5;
assign state[5] = load ? load_value[5] : c6;

endmodule