module tb_sr_latch(
);
reg s,r;
wire q,qbar;
sr_latch uut(s,r,q,qbar);
initial begin
s=0; r=0; #10;
s=0; r=1; #10;
s=1; r=0; #10;
s=1; r=1; #10;
$finish;
end
endmodule
