module d_flipflop(
    input D,
    input CLK,
    output reg Q,
    output Qbar
);

always @(posedge CLK)
begin
    Q <= D;
end

assign Qbar = ~Q;

endmodule
