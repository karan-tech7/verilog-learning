module ripple_carry_adder_tb;
reg [3:0]a,b;
reg cin;
wire [3:0]sum;
wire cout;
ripple_carry_adder uut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);
initial begin
$dumpfile("ripple.vcd");
$dumpvars(0,ripple_carry_adder_tb);
a=4'b1010;b=4'b0101;cin=0;#10;
a=4'b1111;b=4'b0001;cin=0;#10;
a=4'b1100;b=4'b0011;cin=0;#10;
a=4'b1111;b=4'b1111;cin=0;#10;
$finish;
end
initial begin
$monitor("a=%b b=%b cin=%b sum=%b cout=%b",
         a, b, cin, sum, cout);
end
endmodule
