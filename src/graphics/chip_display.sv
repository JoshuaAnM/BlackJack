// Generated from poker_chip_16x16.csv and its palette.
// Original frame size: 16 x 12; frame count: 1.
module chip_display #(parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [10:0] x, y;
    logic [2:0] color_index;
    integer row_number;

    always_comb begin
        x = 0;
        y = 0;
        row_number = 0;
        color_index = 0;
        if (enable && pixel_col >= icon_x && pixel_row >= icon_y &&
            pixel_col - icon_x < 16 * SCALE &&
            pixel_row - icon_y < 12 * SCALE ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = y;
            case (row_number)
                0: begin
                    if (x == 5) color_index = 3'd1;
                    if (x == 6) color_index = 3'd2;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x == 9) color_index = 3'd2;
                    if (x == 10) color_index = 3'd1;
                end
                1: begin
                    if (x == 3) color_index = 3'd1;
                    if (x >= 4 && x < 7) color_index = 3'd2;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x >= 9 && x < 12) color_index = 3'd2;
                    if (x == 12) color_index = 3'd1;
                end
                2: begin
                    if (x == 1) color_index = 3'd1;
                    if (x >= 2 && x < 5) color_index = 3'd3;
                    if (x == 5) color_index = 3'd4;
                    if (x >= 6 && x < 10) color_index = 3'd2;
                    if (x == 10) color_index = 3'd4;
                    if (x >= 11 && x < 14) color_index = 3'd3;
                    if (x == 14) color_index = 3'd1;
                end
                3: begin
                    if (x == 0) color_index = 3'd1;
                    if (x >= 1 && x < 3) color_index = 3'd2;
                    if (x == 3) color_index = 3'd4;
                    if (x >= 4 && x < 12) color_index = 3'd2;
                    if (x == 12) color_index = 3'd4;
                    if (x >= 13 && x < 15) color_index = 3'd2;
                    if (x == 15) color_index = 3'd1;
                end
                4: begin
                    if (x >= 0 && x < 16) color_index = 3'd2;
                end
                5: begin
                    if (x >= 0 && x < 3) color_index = 3'd3;
                    if (x >= 3 && x < 13) color_index = 3'd2;
                    if (x >= 13 && x < 16) color_index = 3'd3;
                end
                6: begin
                    if (x >= 0 && x < 3) color_index = 3'd2;
                    if (x == 3) color_index = 3'd4;
                    if (x >= 4 && x < 12) color_index = 3'd2;
                    if (x == 12) color_index = 3'd4;
                    if (x >= 13 && x < 16) color_index = 3'd2;
                end
                7: begin
                    if (x == 0) color_index = 3'd4;
                    if (x == 1) color_index = 3'd2;
                    if (x >= 2 && x < 5) color_index = 3'd3;
                    if (x == 5) color_index = 3'd4;
                    if (x >= 6 && x < 11) color_index = 3'd2;
                    if (x >= 11 && x < 14) color_index = 3'd3;
                    if (x == 14) color_index = 3'd2;
                    if (x == 15) color_index = 3'd4;
                end
                8: begin
                    if (x == 0) color_index = 3'd1;
                    if (x == 1) color_index = 3'd4;
                    if (x >= 2 && x < 4) color_index = 3'd3;
                    if (x >= 4 && x < 7) color_index = 3'd2;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x >= 9 && x < 12) color_index = 3'd2;
                    if (x >= 12 && x < 14) color_index = 3'd3;
                    if (x == 14) color_index = 3'd4;
                    if (x == 15) color_index = 3'd1;
                end
                9: begin
                    if (x == 1) color_index = 3'd1;
                    if (x == 2) color_index = 3'd5;
                    if (x >= 3 && x < 6) color_index = 3'd4;
                    if (x == 6) color_index = 3'd2;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x == 9) color_index = 3'd2;
                    if (x >= 10 && x < 13) color_index = 3'd4;
                    if (x == 13) color_index = 3'd5;
                    if (x == 14) color_index = 3'd1;
                end
                10: begin
                    if (x == 2) color_index = 3'd1;
                    if (x >= 3 && x < 7) color_index = 3'd4;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x >= 9 && x < 13) color_index = 3'd4;
                    if (x == 13) color_index = 3'd1;
                end
                11: begin
                    if (x >= 4 && x < 6) color_index = 3'd1;
                    if (x == 6) color_index = 3'd4;
                    if (x >= 7 && x < 9) color_index = 3'd3;
                    if (x == 9) color_index = 3'd4;
                    if (x >= 10 && x < 12) color_index = 3'd1;
                end
                default: color_index = 0;
            endcase
        end
    end

    always_comb begin
        {red, green, blue} = 12'h000;
        visible = 0;
        case (color_index)
            3'd1: begin {red, green, blue} = 12'h111; visible = 1; end
            3'd2: begin {red, green, blue} = 12'hB23; visible = 1; end
            3'd3: begin {red, green, blue} = 12'hFFE; visible = 1; end
            3'd4: begin {red, green, blue} = 12'h823; visible = 1; end
            3'd5: begin {red, green, blue} = 12'hCCB; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
