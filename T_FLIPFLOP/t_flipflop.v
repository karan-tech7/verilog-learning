module t_flipflop(
    input T,
    input CLK,
    output reg Q,
    output Qbar
);

initial begin
    Q = 1'b0;
end

always @(posedge CLK)
begin
    if (T == 1'b1)
        Q <= ~Q;
    else
        Q <= Q;
end

assign Qbar = ~Q;

endmodule
