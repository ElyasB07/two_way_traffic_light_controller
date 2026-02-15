module traffic_outputs(
    input [2:0] state,
    output reg A_G,
    output reg A_Y,
    output reg A_R,
    output reg B_R,
    output reg B_Y,
    output reg B_G
);

    parameter A_GREEN  = 3'b000;
    parameter A_YELLOW = 3'b001;
    parameter ALL_RED1 = 3'b010;
    parameter B_GREEN  = 3'b011;
    parameter B_YELLOW = 3'b100;
    parameter ALL_RED2 = 3'b101;

    always @(*) begin
        A_G = 0; A_Y = 0; A_R = 0;
        B_R = 0; B_Y = 0; B_G = 0;

        case(state)
            A_GREEN:  begin A_G = 1; B_R = 1; end
            A_YELLOW: begin A_Y = 1; B_R = 1; end
            ALL_RED1: begin A_R = 1; B_R = 1; end
            B_GREEN:  begin A_R = 1; B_G = 1; end
            B_YELLOW: begin A_R = 1; B_Y = 1; end
            ALL_RED2: begin A_R = 1; B_R = 1; end
        endcase
    end
endmodule
