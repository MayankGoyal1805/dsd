`timescale 1ns / 1ps
module t_flip_flop (
input T,
input clk,
input reset,
// asynchronous reset
output reg Q
);
always @(posedge clk or posedge reset) begin
if (reset)
Q <= 1'b0;
// reset output
else if (T)
Q <= ~Q;
// toggle when T = 1
else
Q <= Q;
// hold when T = 0
end
endmodule
