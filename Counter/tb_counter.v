`timescale 1ns/1ps
module tb_counter;
reg clk, reset;
wire [3:0] count;
// Instantiate Design Under Test (DUT)
counter DUT (.clk(clk), .reset(reset), .count(count));
// Clock generation (10ns period)
initial begin
clk = 0;
forever #5 clk = ~clk;
end
initial begin
$display("Time | clk reset | count");
$display("---------------------");
reset = 1; #10; // Apply reset
reset = 0; #50;
// Count increments
reset = 1; #10;
// Reset again
reset = 0; #40; // Continue counting
$finish;
end
always @(posedge clk) begin
$display("%4t | %b %b | %b", $time, clk, reset, count);
end
endmodule
