module full_subtractor_tb;
reg a,b,bin;
wire difference,bout;
full_subtractor uut(
    .a(a),
    .b(b),
    .bin(bin),
    .difference(difference),
    .bout(bout)
);
initial begin
$dumpfile("full_subtractor.vcd");
$dumpvars(0,full_subtractor_tb);
$monitor("a=%b b=%b bin=%b | difference=%b bout=%b",a,b,bin,difference,bout);
a=0;b=0;bin=0;#10;
a=0;b=0;bin=1;#10;
a=0;b=1;bin=0;#10;
a=1;b=0;bin=0;#10;
a=1;b=0;bin=1;#10;
a=1;b=1;bin=0;#10;
a=1;b=1;bin=1;#10;
$finish;
end 
endmodule
