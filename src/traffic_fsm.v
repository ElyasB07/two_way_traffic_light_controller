module traffic_fsm(
    input clk,
    input reset_n,
    input tick_1hz,
    output reg [2:0] state,
    output reg [4:0] sec
);

    // States
    parameter A_GREEN  = 3'b000;
    parameter A_YELLOW = 3'b001;
    parameter ALL_RED1 = 3'b010;
    parameter B_GREEN  = 3'b011;
    parameter B_YELLOW = 3'b100;
    parameter ALL_RED2 = 3'b101;

    reg [2:0] next_state;

    // Duration lookup
    function [4:0] time_for_state;
        input [2:0] s;
        begin
            case(s)
                A_GREEN:  time_for_state = 10;
                A_YELLOW: time_for_state = 4;
                ALL_RED1: time_for_state = 2;
                B_GREEN:  time_for_state = 10;
                B_YELLOW: time_for_state = 4;
                ALL_RED2: time_for_state = 2;
                default:  time_for_state = 1;
            endcase
        end
    endfunction

    // Timer + state update
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state <= A_GREEN;
            sec <= time_for_state(A_GREEN);
        end else if (tick_1hz) begin
            if (sec > 0)
                sec <= sec - 1;
            else begin
                state <= next_state;
                sec <= time_for_state(next_state);
            end
        end
    end

    // Next-state logic
    always @(*) begin
        case(state)
            A_GREEN:  next_state = A_YELLOW;
            A_YELLOW: next_state = ALL_RED1;
            ALL_RED1: next_state = B_GREEN;
            B_GREEN:  next_state = B_YELLOW;
            B_YELLOW: next_state = ALL_RED2;
            ALL_RED2: next_state = A_GREEN;
            default:  next_state = A_GREEN;
        endcase
    end
endmodule
