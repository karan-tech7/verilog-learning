module d_flipflop_tb;

reg D, CLK;
wire Q, Qbar;

d_flipflop uut (
    .D(D),
    .CLK(CLK),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin

    $dumpfile("d_flipflop.vcd");
    $dumpvars(0, d_flipflop_tb);

    $monitor("CLK=%b D=%b Q=%b Qbar=%b", CLK, D, Q, Qbar);

    D = 0;
    #10;

    D = 1;
    #10;

    D = 0;
    #10;

    D = 1;
    #10;

    $finish;
end

endmodule
