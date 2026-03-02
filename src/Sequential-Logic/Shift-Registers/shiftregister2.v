module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output reg [3:0] LEDR
);

    wire [3:0] D, D1;
    always @(posedge KEY[0]) begin
        LEDR <= D;
    end

    assign D1[3] = KEY[1] ? KEY[3] : LEDR[3];
    assign D1[2] = KEY[1] ? LEDR[3] : LEDR[2];
    assign D1[1] = KEY[1] ? LEDR[2] : LEDR[1];
    assign D1[0] = KEY[1] ? LEDR[1] : LEDR[0];
    assign D = KEY[2] ? SW : D1;
endmodule
