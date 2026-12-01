`timescale 1ns/1ps
module magnitude_comparator_tb;
reg [3:0]a;
reg [3:0]b;
wire a_gt_b;
wire a_lt_b;
wire a_eq_b;
magnitude_comparator uut(
    .a(a),
    .b(b),
    .a_gt_b(a_gt_b),
    .a_lt_b(a_lt_b),
    .a_eq_b(a_eq_b)
);
initial begin
$dumpfile("magnitude_comparator.vcd");
$dumpvars(0,magnitude_comparator_tb);
$monitor("time=%0t a=%b b=%b gt=%b lt=%b eq=%b",$time,a,b,a_gt_b,a_lt_b,a_eq_b);
a=4'b1010; b=4'b0101;#10;
a=4'b0011; b=4'b1000;#10;
a=4'b0110; b=4'b0110;#10;
a=4'b1100; b=4'b1010;#10;
a=4'b0001; b=4'b0010;#10;
$finish;
end
endmodule
