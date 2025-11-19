`timescale 1ns / 1ps
module jk_flip_flop_tb();
reg J, K, clk, reset;
wire Q;
// Instantiate the JK flip-flop
jk_flip_flop uut (
.J(J),
.K(K),
.clk(clk),
.reset(reset),
.Q(Q)
);
// Generate clock (10 ns period)
always #5 clk = ~clk;
initial begin
clk = 0;
reset = 1; J = 0; K = 0;
#10 reset = 0;
// Test various input combinations
#10 J = 0; K = 0; // no change
#10 J = 0; K = 1; // reset
#10 J = 1; K = 0;
// set
#10 J = 1; K = 1;
// toggle
#10 J = 1; K = 1;
// toggle again
#10 J = 0; K = 0;
// hold
#50 $stop;
end
endmodule
