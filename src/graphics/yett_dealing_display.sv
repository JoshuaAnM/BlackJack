// Generated from yett_dealing.csv and its palette.
// Original frame size: 64 x 64; frame count: 1.
module yett_dealing_display #(parameter SCALE = 4) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [10:0] x, y;
    logic [3:0] color_index;
    integer row_number;

    always_comb begin
        x = 0;
        y = 0;
        row_number = 0;
        color_index = 0;
        if (enable && pixel_col >= icon_x && pixel_row >= icon_y &&
            pixel_col - icon_x < 64 * SCALE &&
            pixel_row - icon_y < 64 * SCALE ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = y;
            case (row_number)
                0: begin
                    if (x >= 23 && x < 32) color_index = 4'd1;
                end
                1: begin
                    if (x >= 23 && x < 32) color_index = 4'd1;
                end
                2: begin
                    if (x >= 17 && x < 24) color_index = 4'd1;
                    if (x >= 24 && x < 31) color_index = 4'd2;
                    if (x >= 31 && x < 38) color_index = 4'd1;
                end
                3: begin
                    if (x >= 17 && x < 24) color_index = 4'd1;
                    if (x >= 24 && x < 31) color_index = 4'd2;
                    if (x >= 31 && x < 38) color_index = 4'd1;
                end
                4: begin
                    if (x >= 11 && x < 19) color_index = 4'd1;
                    if (x >= 19 && x < 37) color_index = 4'd2;
                    if (x == 37) color_index = 4'd1;
                end
                5: begin
                    if (x >= 11 && x < 13) color_index = 4'd1;
                    if (x >= 13 && x < 23) color_index = 4'd2;
                    if (x >= 23 && x < 29) color_index = 4'd3;
                    if (x == 29) color_index = 4'd2;
                    if (x >= 30 && x < 36) color_index = 4'd3;
                    if (x == 36) color_index = 4'd2;
                    if (x >= 37 && x < 43) color_index = 4'd1;
                end
                6: begin
                    if (x >= 11 && x < 13) color_index = 4'd1;
                    if (x >= 13 && x < 23) color_index = 4'd2;
                    if (x >= 23 && x < 29) color_index = 4'd3;
                    if (x == 29) color_index = 4'd2;
                    if (x >= 30 && x < 36) color_index = 4'd3;
                    if (x == 36) color_index = 4'd2;
                    if (x >= 37 && x < 43) color_index = 4'd1;
                end
                7: begin
                    if (x >= 11 && x < 13) color_index = 4'd1;
                    if (x >= 13 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 24) color_index = 4'd3;
                    if (x >= 24 && x < 30) color_index = 4'd2;
                    if (x >= 30 && x < 36) color_index = 4'd3;
                    if (x >= 36 && x < 41) color_index = 4'd2;
                    if (x >= 41 && x < 43) color_index = 4'd1;
                end
                8: begin
                    if (x >= 8 && x < 13) color_index = 4'd1;
                    if (x >= 13 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 24) color_index = 4'd3;
                    if (x >= 24 && x < 30) color_index = 4'd2;
                    if (x >= 30 && x < 36) color_index = 4'd3;
                    if (x >= 36 && x < 41) color_index = 4'd2;
                    if (x >= 41 && x < 43) color_index = 4'd1;
                end
                9: begin
                    if (x >= 8 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 24) color_index = 4'd3;
                    if (x >= 24 && x < 30) color_index = 4'd2;
                    if (x >= 30 && x < 40) color_index = 4'd3;
                    if (x == 40) color_index = 4'd2;
                    if (x >= 41 && x < 43) color_index = 4'd1;
                end
                10: begin
                    if (x >= 8 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 12) color_index = 4'd2;
                    if (x >= 12 && x < 19) color_index = 4'd3;
                    if (x >= 19 && x < 28) color_index = 4'd2;
                    if (x >= 28 && x < 33) color_index = 4'd4;
                    if (x == 33) color_index = 4'd2;
                    if (x >= 34 && x < 40) color_index = 4'd3;
                    if (x == 40) color_index = 4'd2;
                    if (x >= 41 && x < 46) color_index = 4'd1;
                end
                11: begin
                    if (x >= 8 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 12) color_index = 4'd2;
                    if (x >= 12 && x < 19) color_index = 4'd3;
                    if (x == 19) color_index = 4'd2;
                    if (x >= 20 && x < 24) color_index = 4'd4;
                    if (x >= 24 && x < 28) color_index = 4'd2;
                    if (x >= 28 && x < 33) color_index = 4'd4;
                    if (x == 33) color_index = 4'd2;
                    if (x >= 34 && x < 40) color_index = 4'd3;
                    if (x >= 40 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                12: begin
                    if (x >= 6 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 12) color_index = 4'd2;
                    if (x >= 12 && x < 19) color_index = 4'd3;
                    if (x == 19) color_index = 4'd2;
                    if (x >= 20 && x < 24) color_index = 4'd4;
                    if (x >= 24 && x < 28) color_index = 4'd2;
                    if (x >= 28 && x < 33) color_index = 4'd4;
                    if (x == 33) color_index = 4'd2;
                    if (x >= 34 && x < 40) color_index = 4'd3;
                    if (x >= 40 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                13: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 10) color_index = 4'd2;
                    if (x >= 10 && x < 14) color_index = 4'd3;
                    if (x >= 14 && x < 20) color_index = 4'd2;
                    if (x >= 20 && x < 37) color_index = 4'd4;
                    if (x >= 37 && x < 42) color_index = 4'd3;
                    if (x >= 42 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                14: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 10) color_index = 4'd2;
                    if (x >= 10 && x < 14) color_index = 4'd3;
                    if (x >= 14 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 37) color_index = 4'd4;
                    if (x == 37) color_index = 4'd2;
                    if (x >= 38 && x < 42) color_index = 4'd3;
                    if (x >= 42 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                15: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 10) color_index = 4'd2;
                    if (x >= 10 && x < 14) color_index = 4'd3;
                    if (x >= 14 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 37) color_index = 4'd4;
                    if (x == 37) color_index = 4'd2;
                    if (x >= 38 && x < 42) color_index = 4'd3;
                    if (x >= 42 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                16: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 10) color_index = 4'd2;
                    if (x >= 10 && x < 14) color_index = 4'd3;
                    if (x == 14) color_index = 4'd2;
                    if (x >= 15 && x < 22) color_index = 4'd5;
                    if (x >= 22 && x < 30) color_index = 4'd4;
                    if (x >= 30 && x < 37) color_index = 4'd5;
                    if (x == 37) color_index = 4'd2;
                    if (x >= 38 && x < 42) color_index = 4'd3;
                    if (x >= 42 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                17: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 15) color_index = 4'd2;
                    if (x >= 15 && x < 22) color_index = 4'd5;
                    if (x >= 22 && x < 30) color_index = 4'd4;
                    if (x >= 30 && x < 37) color_index = 4'd5;
                    if (x >= 37 && x < 39) color_index = 4'd4;
                    if (x >= 39 && x < 42) color_index = 4'd3;
                    if (x >= 42 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                18: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 16) color_index = 4'd2;
                    if (x >= 16 && x < 39) color_index = 4'd4;
                    if (x >= 39 && x < 44) color_index = 4'd2;
                    if (x >= 44 && x < 46) color_index = 4'd1;
                end
                19: begin
                    if (x >= 6 && x < 8) color_index = 4'd1;
                    if (x >= 8 && x < 13) color_index = 4'd2;
                    if (x >= 13 && x < 25) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd4;
                    if (x >= 27 && x < 39) color_index = 4'd6;
                    if (x == 39) color_index = 4'd2;
                    if (x >= 40 && x < 46) color_index = 4'd1;
                end
                20: begin
                    if (x >= 6 && x < 11) color_index = 4'd1;
                    if (x >= 11 && x < 13) color_index = 4'd2;
                    if (x == 13) color_index = 4'd6;
                    if (x >= 14 && x < 24) color_index = 4'd4;
                    if (x == 24) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd4;
                    if (x == 27) color_index = 4'd6;
                    if (x >= 28 && x < 38) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x == 39) color_index = 4'd2;
                    if (x >= 40 && x < 46) color_index = 4'd1;
                end
                21: begin
                    if (x >= 6 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x == 13) color_index = 4'd6;
                    if (x == 14) color_index = 4'd4;
                    if (x >= 15 && x < 18) color_index = 4'd8;
                    if (x >= 18 && x < 21) color_index = 4'd9;
                    if (x >= 21 && x < 23) color_index = 4'd8;
                    if (x == 23) color_index = 4'd4;
                    if (x == 24) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd4;
                    if (x == 27) color_index = 4'd6;
                    if (x == 28) color_index = 4'd4;
                    if (x >= 29 && x < 32) color_index = 4'd8;
                    if (x >= 32 && x < 35) color_index = 4'd9;
                    if (x >= 35 && x < 37) color_index = 4'd8;
                    if (x == 37) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                22: begin
                    if (x >= 6 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x == 13) color_index = 4'd6;
                    if (x == 14) color_index = 4'd4;
                    if (x >= 15 && x < 18) color_index = 4'd8;
                    if (x >= 18 && x < 21) color_index = 4'd9;
                    if (x >= 21 && x < 23) color_index = 4'd8;
                    if (x == 23) color_index = 4'd4;
                    if (x >= 24 && x < 28) color_index = 4'd6;
                    if (x == 28) color_index = 4'd4;
                    if (x >= 29 && x < 32) color_index = 4'd8;
                    if (x >= 32 && x < 35) color_index = 4'd9;
                    if (x >= 35 && x < 37) color_index = 4'd8;
                    if (x == 37) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                23: begin
                    if (x >= 6 && x < 10) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x == 13) color_index = 4'd6;
                    if (x == 14) color_index = 4'd4;
                    if (x >= 15 && x < 18) color_index = 4'd8;
                    if (x >= 18 && x < 21) color_index = 4'd9;
                    if (x >= 21 && x < 23) color_index = 4'd8;
                    if (x == 23) color_index = 4'd4;
                    if (x == 24) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd7;
                    if (x == 27) color_index = 4'd6;
                    if (x == 28) color_index = 4'd4;
                    if (x >= 29 && x < 32) color_index = 4'd8;
                    if (x >= 32 && x < 35) color_index = 4'd9;
                    if (x >= 35 && x < 37) color_index = 4'd8;
                    if (x == 37) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                24: begin
                    if (x == 9) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x == 13) color_index = 4'd6;
                    if (x == 14) color_index = 4'd4;
                    if (x >= 15 && x < 18) color_index = 4'd8;
                    if (x >= 18 && x < 21) color_index = 4'd9;
                    if (x >= 21 && x < 23) color_index = 4'd8;
                    if (x == 23) color_index = 4'd4;
                    if (x == 24) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd7;
                    if (x == 27) color_index = 4'd6;
                    if (x == 28) color_index = 4'd4;
                    if (x >= 29 && x < 32) color_index = 4'd8;
                    if (x >= 32 && x < 35) color_index = 4'd9;
                    if (x >= 35 && x < 37) color_index = 4'd8;
                    if (x == 37) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                25: begin
                    if (x == 9) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x == 13) color_index = 4'd6;
                    if (x >= 14 && x < 24) color_index = 4'd4;
                    if (x == 24) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd7;
                    if (x == 27) color_index = 4'd6;
                    if (x >= 28 && x < 38) color_index = 4'd4;
                    if (x == 38) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                26: begin
                    if (x == 9) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x >= 13 && x < 25) color_index = 4'd6;
                    if (x >= 25 && x < 27) color_index = 4'd7;
                    if (x >= 27 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                27: begin
                    if (x == 9) color_index = 4'd1;
                    if (x >= 10 && x < 13) color_index = 4'd7;
                    if (x >= 13 && x < 17) color_index = 4'd5;
                    if (x >= 17 && x < 21) color_index = 4'd4;
                    if (x >= 21 && x < 31) color_index = 4'd5;
                    if (x >= 31 && x < 35) color_index = 4'd4;
                    if (x >= 35 && x < 39) color_index = 4'd5;
                    if (x >= 39 && x < 42) color_index = 4'd7;
                    if (x == 42) color_index = 4'd1;
                end
                28: begin
                    if (x >= 9 && x < 13) color_index = 4'd1;
                    if (x >= 13 && x < 39) color_index = 4'd5;
                    if (x >= 39 && x < 43) color_index = 4'd1;
                end
                29: begin
                    if (x == 12) color_index = 4'd1;
                    if (x >= 13 && x < 20) color_index = 4'd5;
                    if (x == 20) color_index = 4'd1;
                    if (x >= 21 && x < 31) color_index = 4'd8;
                    if (x == 31) color_index = 4'd1;
                    if (x >= 32 && x < 39) color_index = 4'd5;
                    if (x == 39) color_index = 4'd1;
                end
                30: begin
                    if (x == 12) color_index = 4'd1;
                    if (x >= 13 && x < 20) color_index = 4'd5;
                    if (x == 20) color_index = 4'd1;
                    if (x >= 21 && x < 31) color_index = 4'd8;
                    if (x == 31) color_index = 4'd1;
                    if (x >= 32 && x < 36) color_index = 4'd5;
                    if (x >= 36 && x < 40) color_index = 4'd1;
                end
                31: begin
                    if (x >= 12 && x < 16) color_index = 4'd1;
                    if (x >= 16 && x < 20) color_index = 4'd5;
                    if (x >= 20 && x < 32) color_index = 4'd1;
                    if (x >= 32 && x < 36) color_index = 4'd5;
                    if (x >= 36 && x < 38) color_index = 4'd1;
                end
                32: begin
                    if (x >= 13 && x < 16) color_index = 4'd1;
                    if (x == 16) color_index = 4'd5;
                    if (x >= 17 && x < 20) color_index = 4'd2;
                    if (x >= 20 && x < 32) color_index = 4'd1;
                    if (x >= 32 && x < 35) color_index = 4'd2;
                    if (x == 35) color_index = 4'd5;
                    if (x >= 36 && x < 38) color_index = 4'd1;
                end
                33: begin
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x == 16) color_index = 4'd5;
                    if (x >= 17 && x < 20) color_index = 4'd2;
                    if (x >= 20 && x < 32) color_index = 4'd5;
                    if (x >= 32 && x < 35) color_index = 4'd2;
                    if (x == 35) color_index = 4'd5;
                    if (x >= 36 && x < 38) color_index = 4'd6;
                end
                34: begin
                    if (x >= 14 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 20) color_index = 4'd1;
                    if (x == 20) color_index = 4'd5;
                    if (x >= 21 && x < 31) color_index = 4'd2;
                    if (x == 31) color_index = 4'd5;
                    if (x >= 32 && x < 34) color_index = 4'd1;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                end
                35: begin
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 20) color_index = 4'd1;
                    if (x == 20) color_index = 4'd5;
                    if (x >= 21 && x < 31) color_index = 4'd2;
                    if (x == 31) color_index = 4'd5;
                    if (x >= 32 && x < 34) color_index = 4'd1;
                    if (x >= 34 && x < 36) color_index = 4'd10;
                    if (x >= 36 && x < 38) color_index = 4'd6;
                end
                36: begin
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 20) color_index = 4'd11;
                    if (x == 20) color_index = 4'd12;
                    if (x >= 21 && x < 31) color_index = 4'd7;
                    if (x == 31) color_index = 4'd12;
                    if (x >= 32 && x < 36) color_index = 4'd11;
                    if (x >= 36 && x < 38) color_index = 4'd6;
                end
                37: begin
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 19) color_index = 4'd13;
                    if (x == 19) color_index = 4'd11;
                    if (x == 20) color_index = 4'd12;
                    if (x >= 21 && x < 31) color_index = 4'd7;
                    if (x == 31) color_index = 4'd12;
                    if (x == 32) color_index = 4'd11;
                    if (x >= 33 && x < 36) color_index = 4'd13;
                    if (x >= 36 && x < 38) color_index = 4'd6;
                end
                38: begin
                    if (x >= 8 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 19) color_index = 4'd13;
                    if (x == 19) color_index = 4'd11;
                    if (x >= 20 && x < 32) color_index = 4'd12;
                    if (x == 32) color_index = 4'd11;
                    if (x >= 33 && x < 36) color_index = 4'd13;
                    if (x >= 36 && x < 43) color_index = 4'd6;
                end
                39: begin
                    if (x >= 8 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 19) color_index = 4'd13;
                    if (x == 19) color_index = 4'd11;
                    if (x >= 20 && x < 32) color_index = 4'd12;
                    if (x == 32) color_index = 4'd11;
                    if (x >= 33 && x < 36) color_index = 4'd13;
                    if (x == 36) color_index = 4'd10;
                    if (x >= 37 && x < 43) color_index = 4'd6;
                end
                40: begin
                    if (x >= 8 && x < 14) color_index = 4'd10;
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 19) color_index = 4'd13;
                    if (x >= 19 && x < 22) color_index = 4'd11;
                    if (x >= 22 && x < 30) color_index = 4'd12;
                    if (x >= 30 && x < 33) color_index = 4'd11;
                    if (x >= 33 && x < 36) color_index = 4'd13;
                    if (x == 36) color_index = 4'd10;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd10;
                    if (x == 42) color_index = 4'd6;
                end
                41: begin
                    if (x >= 8 && x < 14) color_index = 4'd10;
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 19) color_index = 4'd13;
                    if (x >= 19 && x < 22) color_index = 4'd11;
                    if (x >= 22 && x < 30) color_index = 4'd12;
                    if (x >= 30 && x < 33) color_index = 4'd11;
                    if (x >= 33 && x < 36) color_index = 4'd13;
                    if (x == 36) color_index = 4'd10;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd10;
                    if (x == 42) color_index = 4'd6;
                end
                42: begin
                    if (x >= 4 && x < 8) color_index = 4'd6;
                    if (x >= 8 && x < 14) color_index = 4'd10;
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 18) color_index = 4'd11;
                    if (x >= 18 && x < 21) color_index = 4'd13;
                    if (x == 21) color_index = 4'd11;
                    if (x >= 22 && x < 30) color_index = 4'd12;
                    if (x == 30) color_index = 4'd11;
                    if (x >= 31 && x < 34) color_index = 4'd13;
                    if (x >= 34 && x < 37) color_index = 4'd11;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd10;
                    if (x >= 42 && x < 47) color_index = 4'd6;
                end
                43: begin
                    if (x >= 4 && x < 6) color_index = 4'd6;
                    if (x >= 6 && x < 14) color_index = 4'd10;
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 18) color_index = 4'd11;
                    if (x >= 18 && x < 21) color_index = 4'd13;
                    if (x == 21) color_index = 4'd11;
                    if (x >= 22 && x < 25) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x >= 27 && x < 30) color_index = 4'd12;
                    if (x == 30) color_index = 4'd11;
                    if (x >= 31 && x < 34) color_index = 4'd13;
                    if (x >= 34 && x < 37) color_index = 4'd11;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 42) color_index = 4'd10;
                    if (x >= 42 && x < 47) color_index = 4'd6;
                end
                44: begin
                    if (x >= 4 && x < 6) color_index = 4'd6;
                    if (x >= 6 && x < 14) color_index = 4'd10;
                    if (x >= 14 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 18) color_index = 4'd11;
                    if (x >= 18 && x < 21) color_index = 4'd13;
                    if (x == 21) color_index = 4'd11;
                    if (x >= 22 && x < 25) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x >= 27 && x < 30) color_index = 4'd12;
                    if (x == 30) color_index = 4'd11;
                    if (x >= 31 && x < 34) color_index = 4'd13;
                    if (x >= 34 && x < 37) color_index = 4'd11;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 45) color_index = 4'd10;
                    if (x >= 45 && x < 47) color_index = 4'd6;
                end
                45: begin
                    if (x >= 4 && x < 6) color_index = 4'd6;
                    if (x >= 6 && x < 10) color_index = 4'd10;
                    if (x >= 10 && x < 16) color_index = 4'd6;
                    if (x >= 16 && x < 18) color_index = 4'd11;
                    if (x >= 18 && x < 21) color_index = 4'd13;
                    if (x == 21) color_index = 4'd11;
                    if (x >= 22 && x < 25) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x == 29) color_index = 4'd12;
                    if (x == 30) color_index = 4'd11;
                    if (x >= 31 && x < 34) color_index = 4'd13;
                    if (x >= 34 && x < 37) color_index = 4'd11;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 45) color_index = 4'd10;
                    if (x >= 45 && x < 47) color_index = 4'd6;
                end
                46: begin
                    if (x >= 4 && x < 6) color_index = 4'd6;
                    if (x >= 6 && x < 10) color_index = 4'd10;
                    if (x >= 10 && x < 12) color_index = 4'd6;
                    if (x >= 12 && x < 15) color_index = 4'd10;
                    if (x >= 15 && x < 22) color_index = 4'd11;
                    if (x >= 22 && x < 25) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x == 29) color_index = 4'd12;
                    if (x >= 30 && x < 37) color_index = 4'd11;
                    if (x >= 37 && x < 39) color_index = 4'd6;
                    if (x >= 39 && x < 45) color_index = 4'd10;
                    if (x >= 45 && x < 51) color_index = 4'd6;
                end
                47: begin
                    if (x >= 0 && x < 4) color_index = 4'd6;
                    if (x >= 4 && x < 10) color_index = 4'd10;
                    if (x >= 10 && x < 12) color_index = 4'd6;
                    if (x >= 12 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 45) color_index = 4'd10;
                    if (x >= 45 && x < 51) color_index = 4'd6;
                end
                48: begin
                    if (x >= 0 && x < 4) color_index = 4'd6;
                    if (x >= 4 && x < 10) color_index = 4'd10;
                    if (x >= 10 && x < 12) color_index = 4'd6;
                    if (x >= 12 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 37) color_index = 4'd10;
                    if (x >= 37 && x < 51) color_index = 4'd6;
                end
                49: begin
                    if (x >= 0 && x < 4) color_index = 4'd6;
                    if (x >= 4 && x < 10) color_index = 4'd10;
                    if (x >= 10 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 37) color_index = 4'd10;
                    if (x == 37) color_index = 4'd6;
                    if (x >= 38 && x < 48) color_index = 4'd8;
                    if (x >= 48 && x < 51) color_index = 4'd6;
                end
                50: begin
                    if (x >= 0 && x < 2) color_index = 4'd6;
                    if (x >= 2 && x < 10) color_index = 4'd4;
                    if (x >= 10 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 37) color_index = 4'd10;
                    if (x == 37) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 47) color_index = 4'd15;
                    if (x == 47) color_index = 4'd8;
                    if (x >= 48 && x < 51) color_index = 4'd6;
                end
                51: begin
                    if (x >= 0 && x < 2) color_index = 4'd6;
                    if (x >= 2 && x < 10) color_index = 4'd4;
                    if (x >= 10 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 37) color_index = 4'd10;
                    if (x == 37) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 47) color_index = 4'd15;
                    if (x == 47) color_index = 4'd8;
                    if (x >= 48 && x < 51) color_index = 4'd6;
                end
                52: begin
                    if (x >= 0 && x < 2) color_index = 4'd6;
                    if (x >= 2 && x < 14) color_index = 4'd4;
                    if (x >= 14 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x >= 29 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 47) color_index = 4'd15;
                    if (x == 47) color_index = 4'd8;
                    if (x >= 48 && x < 51) color_index = 4'd6;
                end
                53: begin
                    if (x >= 0 && x < 14) color_index = 4'd4;
                    if (x >= 14 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x >= 29 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 47) color_index = 4'd15;
                    if (x == 47) color_index = 4'd8;
                    if (x >= 48 && x < 51) color_index = 4'd6;
                end
                54: begin
                    if (x >= 0 && x < 14) color_index = 4'd4;
                    if (x >= 14 && x < 18) color_index = 4'd6;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 42) color_index = 4'd15;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                55: begin
                    if (x >= 0 && x < 5) color_index = 4'd4;
                    if (x >= 5 && x < 15) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                    if (x == 38) color_index = 4'd8;
                    if (x >= 39 && x < 42) color_index = 4'd15;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                56: begin
                    if (x >= 1 && x < 5) color_index = 4'd7;
                    if (x == 5) color_index = 4'd6;
                    if (x >= 6 && x < 14) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 38) color_index = 4'd6;
                    if (x >= 38 && x < 42) color_index = 4'd8;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                57: begin
                    if (x >= 1 && x < 5) color_index = 4'd7;
                    if (x == 5) color_index = 4'd6;
                    if (x == 6) color_index = 4'd8;
                    if (x >= 7 && x < 13) color_index = 4'd15;
                    if (x == 13) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 42) color_index = 4'd6;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                58: begin
                    if (x >= 2 && x < 5) color_index = 4'd4;
                    if (x == 5) color_index = 4'd6;
                    if (x == 6) color_index = 4'd8;
                    if (x >= 7 && x < 13) color_index = 4'd15;
                    if (x == 13) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 41) color_index = 4'd10;
                    if (x == 41) color_index = 4'd6;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                59: begin
                    if (x == 5) color_index = 4'd6;
                    if (x == 6) color_index = 4'd8;
                    if (x >= 7 && x < 13) color_index = 4'd15;
                    if (x == 13) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x >= 29 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 41) color_index = 4'd10;
                    if (x == 41) color_index = 4'd6;
                    if (x >= 42 && x < 50) color_index = 4'd4;
                end
                60: begin
                    if (x == 5) color_index = 4'd6;
                    if (x == 6) color_index = 4'd8;
                    if (x >= 7 && x < 13) color_index = 4'd15;
                    if (x == 13) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 29) color_index = 4'd14;
                    if (x >= 29 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 41) color_index = 4'd10;
                    if (x >= 41 && x < 43) color_index = 4'd6;
                end
                61: begin
                    if (x == 5) color_index = 4'd6;
                    if (x >= 6 && x < 14) color_index = 4'd8;
                    if (x == 14) color_index = 4'd6;
                    if (x >= 15 && x < 18) color_index = 4'd10;
                    if (x >= 18 && x < 24) color_index = 4'd11;
                    if (x == 24) color_index = 4'd12;
                    if (x >= 25 && x < 27) color_index = 4'd14;
                    if (x == 27) color_index = 4'd12;
                    if (x >= 28 && x < 34) color_index = 4'd11;
                    if (x >= 34 && x < 41) color_index = 4'd10;
                    if (x >= 41 && x < 43) color_index = 4'd6;
                end
                62: begin
                    if (x >= 5 && x < 15) color_index = 4'd6;
                end
                default: color_index = 0;
            endcase
        end
    end

    always_comb begin
        {red, green, blue} = 12'h000;
        visible = 0;
        case (color_index)
            4'd1: begin {red, green, blue} = 12'h210; visible = 1; end
            4'd2: begin {red, green, blue} = 12'h742; visible = 1; end
            4'd3: begin {red, green, blue} = 12'h953; visible = 1; end
            4'd4: begin {red, green, blue} = 12'hFB8; visible = 1; end
            4'd5: begin {red, green, blue} = 12'h531; visible = 1; end
            4'd6: begin {red, green, blue} = 12'h111; visible = 1; end
            4'd7: begin {red, green, blue} = 12'hC86; visible = 1; end
            4'd8: begin {red, green, blue} = 12'hFFE; visible = 1; end
            4'd9: begin {red, green, blue} = 12'h58A; visible = 1; end
            4'd10: begin {red, green, blue} = 12'h333; visible = 1; end
            4'd11: begin {red, green, blue} = 12'h212; visible = 1; end
            4'd12: begin {red, green, blue} = 12'h823; visible = 1; end
            4'd13: begin {red, green, blue} = 12'h545; visible = 1; end
            4'd14: begin {red, green, blue} = 12'h512; visible = 1; end
            4'd15: begin {red, green, blue} = 12'h347; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
