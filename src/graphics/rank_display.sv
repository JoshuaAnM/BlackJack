// Generated from card_ranks_sheet.csv and its palette.
// Corrected rank 9 and 10 boundaries; original interface preserved.
// Original frame size: 12 x 8; frame count: 13.
module rank_display #(parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    input logic [3:0] frame,
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [10:0] x, y;
    logic [0:0] color_index;
    integer row_number;

    always_comb begin
        x = 0;
        y = 0;
        row_number = 0;
        color_index = 0;
        if (enable && pixel_col >= icon_x && pixel_row >= icon_y &&
            pixel_col - icon_x < 12 * SCALE &&
            pixel_row - icon_y < 8 * SCALE && frame < 13 ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = frame * 8 + y;
            case (row_number)
                0: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                1: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                2: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                3: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                4: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                5: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                6: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                8: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                9: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                10: begin
                    if (x == 4) color_index = 1'd1;
                end
                11: begin
                    if (x == 3) color_index = 1'd1;
                end
                12: begin
                    if (x == 2) color_index = 1'd1;
                end
                13: begin
                    if (x == 1) color_index = 1'd1;
                end
                14: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                16: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                17: begin
                    if (x == 4) color_index = 1'd1;
                end
                18: begin
                    if (x == 4) color_index = 1'd1;
                end
                19: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                20: begin
                    if (x == 4) color_index = 1'd1;
                end
                21: begin
                    if (x == 4) color_index = 1'd1;
                end
                22: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                24: begin
                    if (x == 3) color_index = 1'd1;
                end
                25: begin
                    if (x >= 2 && x < 4) color_index = 1'd1;
                end
                26: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                27: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                28: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                29: begin
                    if (x == 3) color_index = 1'd1;
                end
                30: begin
                    if (x == 3) color_index = 1'd1;
                end
                32: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                33: begin
                    if (x == 0) color_index = 1'd1;
                end
                34: begin
                    if (x == 0) color_index = 1'd1;
                end
                35: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                36: begin
                    if (x == 4) color_index = 1'd1;
                end
                37: begin
                    if (x == 4) color_index = 1'd1;
                end
                38: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                40: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                41: begin
                    if (x == 0) color_index = 1'd1;
                end
                42: begin
                    if (x == 0) color_index = 1'd1;
                end
                43: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                44: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                45: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                46: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                48: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                49: begin
                    if (x == 4) color_index = 1'd1;
                end
                50: begin
                    if (x == 3) color_index = 1'd1;
                end
                51: begin
                    if (x == 2) color_index = 1'd1;
                end
                52: begin
                    if (x == 1) color_index = 1'd1;
                end
                53: begin
                    if (x == 1) color_index = 1'd1;
                end
                54: begin
                    if (x == 1) color_index = 1'd1;
                end
                56: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                57: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                58: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                59: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                60: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                61: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                62: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                64: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                65: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                66: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                67: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                68: begin
                    if (x == 4) color_index = 1'd1;
                end
                69: begin
                    if (x == 4) color_index = 1'd1;
                end
                70: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                72: begin
                    if (x == 1) color_index = 1'd1;
                    if (x >= 6 && x < 9) color_index = 1'd1;
                end
                73: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                    if (x == 5) color_index = 1'd1;
                    if (x == 9) color_index = 1'd1;
                end
                74: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 5) color_index = 1'd1;
                    if (x >= 8 && x < 10) color_index = 1'd1;
                end
                75: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 5) color_index = 1'd1;
                    if (x == 7) color_index = 1'd1;
                    if (x == 9) color_index = 1'd1;
                end
                76: begin
                    if (x == 1) color_index = 1'd1;
                    if (x >= 5 && x < 7) color_index = 1'd1;
                    if (x == 9) color_index = 1'd1;
                end
                77: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 5) color_index = 1'd1;
                    if (x == 9) color_index = 1'd1;
                end
                78: begin
                    if (x >= 0 && x < 3) color_index = 1'd1;
                    if (x >= 6 && x < 9) color_index = 1'd1;
                end
                80: begin
                    if (x >= 2 && x < 5) color_index = 1'd1;
                end
                81: begin
                    if (x == 3) color_index = 1'd1;
                end
                82: begin
                    if (x == 3) color_index = 1'd1;
                end
                83: begin
                    if (x == 3) color_index = 1'd1;
                end
                84: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                85: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                86: begin
                    if (x >= 1 && x < 3) color_index = 1'd1;
                end
                88: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                89: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                90: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                91: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                92: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                93: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                94: begin
                    if (x >= 1 && x < 3) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                96: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                97: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                98: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                end
                99: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                end
                100: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                end
                101: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                102: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                default: color_index = 0;
            endcase
        end
    end

    always_comb begin
        {red, green, blue} = 12'h000;
        visible = 0;
        case (color_index)
            1'd1: begin {red, green, blue} = 12'h111; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
