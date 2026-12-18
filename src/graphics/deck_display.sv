// Generated from card_deck.csv and its palette.
// Original frame size: 32 x 48; frame count: 1.
module deck_display #(parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [10:0] x, y;
    logic [1:0] color_index;
    integer row_number;

    always_comb begin
        x = 0;
        y = 0;
        row_number = 0;
        color_index = 0;
        if (enable && pixel_col >= icon_x && pixel_row >= icon_y &&
            pixel_col - icon_x < 32 * SCALE &&
            pixel_row - icon_y < 48 * SCALE ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = y;
            case (row_number)
                0: begin
                    if (x >= 3 && x < 29) color_index = 2'd1;
                end
                1: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                2: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                3: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                4: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                5: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x >= 7 && x < 25) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                6: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                7: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x == 9) color_index = 2'd2;
                    if (x >= 10 && x < 15) color_index = 2'd3;
                    if (x >= 15 && x < 17) color_index = 2'd2;
                    if (x >= 17 && x < 22) color_index = 2'd3;
                    if (x == 22) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                8: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x >= 9 && x < 11) color_index = 2'd2;
                    if (x >= 11 && x < 14) color_index = 2'd3;
                    if (x >= 14 && x < 17) color_index = 2'd2;
                    if (x >= 17 && x < 21) color_index = 2'd3;
                    if (x >= 21 && x < 23) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                9: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x >= 10 && x < 12) color_index = 2'd2;
                    if (x >= 12 && x < 14) color_index = 2'd3;
                    if (x == 14) color_index = 2'd2;
                    if (x >= 15 && x < 17) color_index = 2'd3;
                    if (x == 17) color_index = 2'd2;
                    if (x >= 18 && x < 20) color_index = 2'd3;
                    if (x >= 20 && x < 22) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                10: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x >= 10 && x < 12) color_index = 2'd2;
                    if (x == 12) color_index = 2'd3;
                    if (x == 13) color_index = 2'd2;
                    if (x >= 14 && x < 17) color_index = 2'd3;
                    if (x == 17) color_index = 2'd2;
                    if (x >= 18 && x < 20) color_index = 2'd3;
                    if (x >= 20 && x < 22) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                11: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x >= 11 && x < 14) color_index = 2'd2;
                    if (x >= 14 && x < 18) color_index = 2'd3;
                    if (x == 18) color_index = 2'd2;
                    if (x == 19) color_index = 2'd3;
                    if (x == 20) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                12: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 12) color_index = 2'd3;
                    if (x == 12) color_index = 2'd2;
                    if (x >= 13 && x < 18) color_index = 2'd3;
                    if (x >= 18 && x < 21) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                13: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 12) color_index = 2'd3;
                    if (x == 12) color_index = 2'd2;
                    if (x >= 13 && x < 19) color_index = 2'd3;
                    if (x == 19) color_index = 2'd2;
                    if (x >= 20 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                14: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x >= 11 && x < 14) color_index = 2'd2;
                    if (x >= 14 && x < 18) color_index = 2'd3;
                    if (x >= 18 && x < 21) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                15: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x == 11) color_index = 2'd2;
                    if (x == 12) color_index = 2'd3;
                    if (x >= 13 && x < 15) color_index = 2'd2;
                    if (x >= 15 && x < 18) color_index = 2'd3;
                    if (x == 18) color_index = 2'd2;
                    if (x == 19) color_index = 2'd3;
                    if (x == 20) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                16: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x == 11) color_index = 2'd2;
                    if (x >= 12 && x < 14) color_index = 2'd3;
                    if (x == 14) color_index = 2'd2;
                    if (x >= 15 && x < 17) color_index = 2'd3;
                    if (x == 17) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x == 21) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                17: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x >= 10 && x < 12) color_index = 2'd2;
                    if (x >= 12 && x < 14) color_index = 2'd3;
                    if (x >= 14 && x < 18) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x == 21) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                18: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x >= 9 && x < 11) color_index = 2'd2;
                    if (x >= 11 && x < 15) color_index = 2'd3;
                    if (x >= 15 && x < 17) color_index = 2'd2;
                    if (x >= 17 && x < 22) color_index = 2'd3;
                    if (x == 22) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                19: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x == 9) color_index = 2'd2;
                    if (x >= 10 && x < 15) color_index = 2'd3;
                    if (x >= 15 && x < 17) color_index = 2'd2;
                    if (x >= 17 && x < 22) color_index = 2'd3;
                    if (x == 22) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                20: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x == 9) color_index = 2'd2;
                    if (x >= 10 && x < 15) color_index = 2'd3;
                    if (x >= 15 && x < 17) color_index = 2'd2;
                    if (x >= 17 && x < 21) color_index = 2'd3;
                    if (x >= 21 && x < 23) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                21: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x == 10) color_index = 2'd2;
                    if (x >= 11 && x < 14) color_index = 2'd3;
                    if (x >= 14 && x < 18) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x >= 21 && x < 23) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                22: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x == 10) color_index = 2'd2;
                    if (x >= 11 && x < 14) color_index = 2'd3;
                    if (x >= 14 && x < 18) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x == 21) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                23: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x >= 10 && x < 12) color_index = 2'd2;
                    if (x >= 12 && x < 14) color_index = 2'd3;
                    if (x == 14) color_index = 2'd2;
                    if (x >= 15 && x < 17) color_index = 2'd3;
                    if (x >= 17 && x < 19) color_index = 2'd2;
                    if (x == 19) color_index = 2'd3;
                    if (x >= 20 && x < 22) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                24: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x == 11) color_index = 2'd2;
                    if (x == 12) color_index = 2'd3;
                    if (x >= 13 && x < 15) color_index = 2'd2;
                    if (x >= 15 && x < 18) color_index = 2'd3;
                    if (x == 18) color_index = 2'd2;
                    if (x == 19) color_index = 2'd3;
                    if (x == 20) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                25: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x == 11) color_index = 2'd2;
                    if (x == 12) color_index = 2'd3;
                    if (x == 13) color_index = 2'd2;
                    if (x >= 14 && x < 18) color_index = 2'd3;
                    if (x >= 18 && x < 21) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                26: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x >= 11 && x < 14) color_index = 2'd2;
                    if (x >= 14 && x < 19) color_index = 2'd3;
                    if (x == 19) color_index = 2'd2;
                    if (x >= 20 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                27: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 12) color_index = 2'd3;
                    if (x >= 12 && x < 14) color_index = 2'd2;
                    if (x >= 14 && x < 19) color_index = 2'd3;
                    if (x == 19) color_index = 2'd2;
                    if (x >= 20 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                28: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x >= 11 && x < 15) color_index = 2'd2;
                    if (x >= 15 && x < 18) color_index = 2'd3;
                    if (x >= 18 && x < 21) color_index = 2'd2;
                    if (x >= 21 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                29: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 11) color_index = 2'd3;
                    if (x == 11) color_index = 2'd2;
                    if (x >= 12 && x < 14) color_index = 2'd3;
                    if (x == 14) color_index = 2'd2;
                    if (x >= 15 && x < 17) color_index = 2'd3;
                    if (x >= 17 && x < 19) color_index = 2'd2;
                    if (x == 19) color_index = 2'd3;
                    if (x >= 20 && x < 22) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                30: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 10) color_index = 2'd3;
                    if (x >= 10 && x < 12) color_index = 2'd2;
                    if (x >= 12 && x < 15) color_index = 2'd3;
                    if (x == 15) color_index = 2'd2;
                    if (x == 16) color_index = 2'd3;
                    if (x == 17) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x == 21) color_index = 2'd2;
                    if (x >= 22 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                31: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x >= 9 && x < 11) color_index = 2'd2;
                    if (x >= 11 && x < 15) color_index = 2'd3;
                    if (x >= 15 && x < 18) color_index = 2'd2;
                    if (x >= 18 && x < 21) color_index = 2'd3;
                    if (x >= 21 && x < 23) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                32: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x == 8) color_index = 2'd3;
                    if (x == 9) color_index = 2'd2;
                    if (x >= 10 && x < 16) color_index = 2'd3;
                    if (x == 16) color_index = 2'd2;
                    if (x >= 17 && x < 22) color_index = 2'd3;
                    if (x == 22) color_index = 2'd2;
                    if (x == 23) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                33: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x == 7) color_index = 2'd2;
                    if (x >= 8 && x < 24) color_index = 2'd3;
                    if (x == 24) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                34: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 7) color_index = 2'd3;
                    if (x >= 7 && x < 25) color_index = 2'd2;
                    if (x >= 25 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                35: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                36: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 5) color_index = 2'd2;
                    if (x >= 5 && x < 27) color_index = 2'd3;
                    if (x >= 27 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                37: begin
                    if (x == 2) color_index = 2'd1;
                    if (x >= 3 && x < 29) color_index = 2'd2;
                    if (x == 29) color_index = 2'd1;
                end
                38: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                39: begin
                    if (x >= 2 && x < 30) color_index = 2'd1;
                end
                40: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                41: begin
                    if (x >= 2 && x < 30) color_index = 2'd1;
                end
                42: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                43: begin
                    if (x >= 2 && x < 30) color_index = 2'd1;
                end
                44: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                45: begin
                    if (x >= 2 && x < 30) color_index = 2'd1;
                end
                46: begin
                    if (x >= 2 && x < 4) color_index = 2'd1;
                    if (x >= 4 && x < 28) color_index = 2'd2;
                    if (x >= 28 && x < 30) color_index = 2'd1;
                end
                47: begin
                    if (x >= 3 && x < 29) color_index = 2'd1;
                end
                default: color_index = 0;
            endcase
        end
    end

    always_comb begin
        {red, green, blue} = 12'h000;
        visible = 0;
        case (color_index)
            2'd1: begin {red, green, blue} = 12'h111; visible = 1; end
            2'd2: begin {red, green, blue} = 12'hFFE; visible = 1; end
            2'd3: begin {red, green, blue} = 12'h347; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
