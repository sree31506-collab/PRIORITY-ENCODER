module priority_encoder(
    input  [3:0] D,
    output reg [1:0] Y,
    output reg Valid
);

always @(*) begin
    Valid = 1'b1;

    casex(D)
        4'b1xxx: Y = 2'b11; // D3 highest priority
        4'b01xx: Y = 2'b10; // D2
        4'b001x: Y = 2'b01; // D1
        4'b0001: Y = 2'b00; // D0
        default: begin
            Y = 2'b00;
            Valid = 1'b0;
        end
    endcase

end

endmodule