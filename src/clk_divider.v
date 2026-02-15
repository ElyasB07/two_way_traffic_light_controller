module clk_divider(
    input clk,
    input reset_n,
    output reg tick_1hz
);

    reg [25:0] div;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            div <= 0;
            tick_1hz <= 0;
        end else begin
            if (div == 50_000_000 - 1) begin
                div <= 0;
                tick_1hz <= 1;
            end else begin
                div <= div + 1;
                tick_1hz <= 0;
            end
        end
    end
endmodule
