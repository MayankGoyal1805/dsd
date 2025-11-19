`timescale 1ns / 1ps
module t_flip_flop_tb();
reg T, clk, reset;
wire Q;
// Instantiate T Flip-Flop
t_flip_flop uut (
.T(T),
.clk(clk),
.reset(reset),
.Q(Q)
);
// Clock generation (10 ns period)
always #5 clk = ~clk;
initial begin
clk = 0;
reset = 1; T = 0;
#20 reset = 0;
#10 T = 1;
// toggle
#20 T = 0;
// hold
#20 T = 1;
// toggle
#20 T = 1;
// toggle again
#20 T = 0;
// hold
#50 $stop;
end
endmodule
