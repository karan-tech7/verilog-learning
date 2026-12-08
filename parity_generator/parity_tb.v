module parity_tb;

reg [3:0] data;
wire parity;

parity_generator uut(
    .data(data),
    .parity(parity)
);

initial begin
$dumpfile("parity.vcd");
$dumpvars(0, parity_tb);
    $monitor("Data = %b | Parity = %b", data, parity);

    data = 4'b0000; #10;
    data = 4'b0001; #10;
    data = 4'b0011; #10;
    data = 4'b1011; #10;
    data = 4'b1101; #10;
    data = 4'b1111; #10;

    $finish;

end

endmodule
