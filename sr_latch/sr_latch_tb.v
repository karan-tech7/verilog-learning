module sr_latch_tb;

reg S, R;
wire Q, Qbar;

sr_latch uut (
    .S(S),
    .R(R),
    .Q(Q),
    .Qbar(Qbar)
);

initial begin
$dumpfile("sr_latch.vcd");
$dumpvars(0, sr_latch_tb);
    $monitor("S=%b R=%b Q=%b Qbar=%b", S, R, Q, Qbar);

    S=0; R=1;
    #10;

    S=1; R=0;
    #10;

    S=0; R=0;
    #10;

    S=1; R=1;
    #10;

    $finish;
end

endmodule
