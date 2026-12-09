module jk_flipflop_tb;

reg J, K, CLK;
wire Q, Qbar;

jk_flipflop uut (
    .J(J),
    .K(K),
    .CLK(CLK),
    .Q(Q),
    .Qbar(Qbar)
);

// Clock generation
initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin

    $dumpfile("jk_flipflop.vcd");
    $dumpvars(0, jk_flipflop_tb);

    $monitor("CLK=%b J=%b K=%b Q=%b Qbar=%b",
              CLK, J, K, Q, Qbar);

    J=0; K=0;
    #10;

    J=1; K=0;
    #10;

    J=0; K=1;
    #10;

    J=1; K=1;
    #20;

    $finish;
end

endmodule
