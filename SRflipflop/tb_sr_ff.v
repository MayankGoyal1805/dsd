`timescale 1ns/1ps
module tb_sr_ff;
reg S, R, clk;
wire Q, Qbar;
sr_ff DUT (.S(S), .R(R), .clk(clk), .Q(Q), .Qbar(Qbar));
// Clock generator (10 ns period)
initial begin
clk = 0;
forever #5 clk = ~clk;
end
initial begin
$display("Time | clk | S R | Q Qbar");
$display("-------------------");
S=0; R=0; #10;
$display("%4t | %b | %b %b| %b %b", $time, clk, S, R, Q, Qbar);
S=1; R=0; #10; // Set
$display("%4t | %b | %b %b | %b %b", $time, clk, S, R, Q, Qbar);
S=0; R=1; #10; // Reset
$display("%4t | %b | %b %b | %b %b", $time, clk, S, R, Q, Qbar);
S=0; R=0; #10; // Hold
$display("%4t | %b | %b %b | %b %b", $time, clk, S, R, Q, Qbar);
S=1; R=1; #10; // Invalid
$display("%4t | %b | %b %b | %b %b", $time, clk, S, R, Q, Qbar);
$finish;
end
endmodule
