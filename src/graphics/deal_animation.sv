// Start is a pulse on clk. frame_tick is one clk pulse per VGA frame.
// Target is latched when start is accepted. done pulses once at arrival.
module deal_animation (
    input logic clk, rst, frame_tick, start,
    input logic [10:0] target_x, target_y,
    output logic [10:0] card_x, card_y,
    output logic busy, done
);
    logic [10:0] goal_x, goal_y;
    always_ff @(posedge clk) begin
        if (rst) begin
            card_x <= 480; card_y <= 250;
            goal_x <= 0; goal_y <= 0;
            busy <= 0; done <= 0;
        end else begin
            done <= 0;
            if (!busy && start) begin
                card_x <= 480; card_y <= 250;
                goal_x <= target_x; goal_y <= target_y;
                busy <= 1;
            end else if (busy && frame_tick) begin
                if (card_x == goal_x && card_y == goal_y) begin
                    busy <= 0; done <= 1;
                end else begin
                    if (card_x < goal_x) begin
                        if (goal_x - card_x <= 12) card_x <= goal_x;
                        else card_x <= card_x + 12;
                    end else if (card_x > goal_x) begin
                        if (card_x - goal_x <= 12) card_x <= goal_x;
                        else card_x <= card_x - 12;
                    end
                    if (card_y < goal_y) begin
                        if (goal_y - card_y <= 8) card_y <= goal_y;
                        else card_y <= card_y + 8;
                    end else if (card_y > goal_y) begin
                        if (card_y - goal_y <= 8) card_y <= goal_y;
                        else card_y <= card_y - 8;
                    end
                end
            end
        end
    end
endmodule
