module t_flipflop_tb;

reg T, CLK;
wire Q, Qbar;

t_flipflop uut (
    .T(T),
    .CLK(CLK),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin

    $dumpfile("t_flipflop.vcd");
    $dumpvars(0, t_flipflop_tb);

    $monitor("CLK=%b T=%b Q=%b Qbar=%b", CLK, T, Q, Qbar);

    T = 0;
    #10;

    T = 1;
    #20;

    T = 0;
    #10;

    T = 1;
    #20;

    $finish;
end

endmodule
