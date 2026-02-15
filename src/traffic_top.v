module traffic_top(
    input CLOCK_50,
    input RESET_N,

    // External LEDs 
    output A_G,
    output A_Y,
    output A_R,
    output B_R,
    output B_Y,
    output B_G,

    output [6:0] HEX0,
    output [6:0] HEX1
);

    wire tick_1hz;
    wire [2:0] state;
    wire [4:0] sec; // countdown timer

    // 1 Hz clock divider
    
    clk_divider clk1(
        .clk(CLOCK_50),
        .reset_n(RESET_N),
        .tick_1hz(tick_1hz)
    );

   
    // FSM + timer

    traffic_fsm fsm1(
        .clk(CLOCK_50),
        .reset_n(RESET_N),
        .tick_1hz(tick_1hz),
        .state(state),
        .sec(sec)
    );

    // LED output controller
 
    traffic_outputs out1(
        .state(state),
        .A_G(A_G),
        .A_Y(A_Y),
        .A_R(A_R),
        .B_R(B_R),
        .B_Y(B_Y),
        .B_G(B_G)
    );

   
    // HEX countdown display
  
    countdown_display disp1(
        .sec(sec),
        .HEX0(HEX0),
        .HEX1(HEX1)
    );

endmodule
