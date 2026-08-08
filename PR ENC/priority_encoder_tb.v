`timescale 1ns/1ps

module priority_encoder_tb;

reg [3:0] D;
wire [1:0] Y;
wire Valid;

priority_encoder uut(
    .D(D),
    .Y(Y),
    .Valid(Valid)
);

initial begin

    $dumpfile("priority_encoder.vcd");
    $dumpvars(0, priority_encoder_tb);

    D = 4'b0000; #10;
    D = 4'b0001; #10;
    D = 4'b0010; #10;
    D = 4'b0100; #10;
    D = 4'b1000; #10;

    D = 4'b0011; #10;
    D = 4'b0110; #10;
    D = 4'b1111; #10;

    $finish;

end

endmodule