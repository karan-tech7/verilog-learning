module parity_checker_tb;

reg [4:0] data;
wire error;

parity_checker uut(
    .data(data),
    .error(error)
);

initial begin

    $dumpfile("parity_checker.vcd");
    $dumpvars(0, parity_checker_tb);

    $monitor("Data = %b | Error = %b", data, error);

    data = 5'b00000; #10;
    data = 5'b00001; #10;
    data = 5'b00011; #10;
    data = 5'b00111; #10;
    data = 5'b10111; #10;
    data = 5'b11011; #10;
    data = 5'b11111; #10;

    $finish;

end

endmodule
