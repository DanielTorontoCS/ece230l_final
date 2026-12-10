//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

wire match = state[5] & state[4] & state[3] & state[2] & ~state[1] & ~state[0] & clk;
wire c1, c2, c3, c4, c5, c6;

dff d0 (
	.clk(clk & en),
	.rst(rst | match),
	.D(~state[0]),
	.Default(1'b0),
	.Q(c1)
);

dff d1 (
	.clk(clk & en),
	.rst(rst | match),
	.D((state[0] ^ state[1])),
	.Default(1'b0),
	.Q(c2)
);

dff d2 (
	.clk(clk & en),
	.rst(rst | match),
	.D(((state[0] & state[1]) ^ state[2])),
	.Default(1'b0),
	.Q(c3)
);

dff d3 (
	.clk(clk & en),
	.rst(rst | match),
	.D(((state[0] & state[1] & state[2]) ^ state[3])),
	.Default(1'b0),
	.Q(c4)
);

dff d4 (
	.clk(clk & en),
	.rst(rst | match),
	.D(((state[0] & state[1] & state[2] & state[3]) ^ state[4])),
	.Default(1'b0),
	.Q(c5)
);

dff d5 (
	.clk(clk & en),
	.rst(rst | match),
	.D(((state[0] & state[1] & state[2] & state[3] & state[4]) ^ state[5])),
	.Default(1'b0),
	.Q(c6)
);

assign state[0] = c1;
assign state[1] = c2;
assign state[2] = c3;
assign state[3] = c4;
assign state[4] = c5;
assign state[5] = c6;

endmodule


