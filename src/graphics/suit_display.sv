// Generated from card_suits_sheet.csv and its palette.
// Original frame size: 13 x 14; frame count: 4.
module suit_display #(parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    input logic [1:0] frame,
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
            pixel_col - icon_x < 13 * SCALE &&
            pixel_row - icon_y < 14 * SCALE && frame < 4 ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = frame * 14 + y;
            case (row_number)
                1: begin
                    if (x >= 1 && x < 5) color_index = 2'd2;
                    if (x >= 7 && x < 10) color_index = 2'd2;
                end
                2: begin
                    if (x >= 1 && x < 5) color_index = 2'd2;
                    if (x >= 6 && x < 11) color_index = 2'd2;
                end
                3: begin
                    if (x >= 0 && x < 12) color_index = 2'd2;
                end
                4: begin
                    if (x >= 0 && x < 12) color_index = 2'd2;
                end
                5: begin
                    if (x >= 0 && x < 12) color_index = 2'd2;
                end
                6: begin
                    if (x >= 1 && x < 11) color_index = 2'd2;
                end
                7: begin
                    if (x >= 2 && x < 10) color_index = 2'd2;
                end
                8: begin
                    if (x >= 3 && x < 9) color_index = 2'd2;
                end
                9: begin
                    if (x >= 3 && x < 9) color_index = 2'd2;
                end
                10: begin
                    if (x >= 4 && x < 8) color_index = 2'd2;
                end
                11: begin
                    if (x >= 5 && x < 7) color_index = 2'd2;
                end
                15: begin
                    if (x == 5) color_index = 2'd2;
                end
                16: begin
                    if (x >= 4 && x < 7) color_index = 2'd2;
                end
                17: begin
                    if (x >= 3 && x < 8) color_index = 2'd2;
                end
                18: begin
                    if (x >= 2 && x < 9) color_index = 2'd2;
                end
                19: begin
                    if (x >= 1 && x < 10) color_index = 2'd2;
                end
                20: begin
                    if (x >= 0 && x < 11) color_index = 2'd2;
                end
                21: begin
                    if (x >= 1 && x < 10) color_index = 2'd2;
                end
                22: begin
                    if (x >= 2 && x < 9) color_index = 2'd2;
                end
                23: begin
                    if (x >= 3 && x < 8) color_index = 2'd2;
                end
                24: begin
                    if (x >= 4 && x < 7) color_index = 2'd2;
                end
                25: begin
                    if (x == 5) color_index = 2'd2;
                end
                28: begin
                    if (x == 6) color_index = 2'd1;
                end
                29: begin
                    if (x >= 5 && x < 8) color_index = 2'd1;
                end
                30: begin
                    if (x >= 4 && x < 9) color_index = 2'd1;
                end
                31: begin
                    if (x >= 3 && x < 10) color_index = 2'd1;
                end
                32: begin
                    if (x >= 2 && x < 11) color_index = 2'd1;
                end
                33: begin
                    if (x >= 1 && x < 12) color_index = 2'd1;
                end
                34: begin
                    if (x >= 0 && x < 12) color_index = 2'd1;
                end
                35: begin
                    if (x >= 0 && x < 13) color_index = 2'd1;
                end
                36: begin
                    if (x >= 1 && x < 12) color_index = 2'd1;
                end
                37: begin
                    if (x >= 2 && x < 11) color_index = 2'd1;
                end
                38: begin
                    if (x >= 4 && x < 9) color_index = 2'd1;
                end
                39: begin
                    if (x == 6) color_index = 2'd1;
                end
                40: begin
                    if (x >= 5 && x < 8) color_index = 2'd1;
                end
                41: begin
                    if (x >= 4 && x < 9) color_index = 2'd1;
                end
                42: begin
                    if (x >= 5 && x < 7) color_index = 2'd1;
                end
                43: begin
                    if (x >= 4 && x < 8) color_index = 2'd1;
                end
                44: begin
                    if (x >= 3 && x < 9) color_index = 2'd1;
                end
                45: begin
                    if (x >= 3 && x < 9) color_index = 2'd1;
                end
                46: begin
                    if (x >= 4 && x < 8) color_index = 2'd1;
                end
                47: begin
                    if (x >= 1 && x < 3) color_index = 2'd1;
                    if (x >= 4 && x < 8) color_index = 2'd1;
                    if (x >= 9 && x < 11) color_index = 2'd1;
                end
                48: begin
                    if (x >= 0 && x < 12) color_index = 2'd1;
                end
                49: begin
                    if (x >= 0 && x < 13) color_index = 2'd1;
                end
                50: begin
                    if (x >= 0 && x < 13) color_index = 2'd1;
                end
                51: begin
                    if (x >= 1 && x < 13) color_index = 2'd1;
                end
                52: begin
                    if (x >= 1 && x < 3) color_index = 2'd1;
                    if (x >= 4 && x < 9) color_index = 2'd1;
                    if (x >= 10 && x < 12) color_index = 2'd1;
                end
                53: begin
                    if (x == 6) color_index = 2'd1;
                end
                54: begin
                    if (x >= 5 && x < 8) color_index = 2'd1;
                end
                55: begin
                    if (x >= 4 && x < 9) color_index = 2'd1;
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
            2'd2: begin {red, green, blue} = 12'hB23; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
