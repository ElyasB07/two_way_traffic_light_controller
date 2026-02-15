module countdown_display(
    input [4:0] sec,
    output [6:0] HEX0,
    output [6:0] HEX1
);

    wire [3:0] ones = sec % 10;
    wire [3:0] tens = sec / 10;

    sevenseg_decoder d0(ones, HEX0);
    sevenseg_decoder d1(tens, HEX1);

endmodule
