// Generated from font_sheet.csv and its palette.
// Original frame size: 5 x 7; frame count: 38.
module font_display #(parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col,
    input logic [10:0] icon_x, icon_y,
    input logic enable,
    input logic [5:0] frame,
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
            pixel_col - icon_x < 5 * SCALE &&
            pixel_row - icon_y < 7 * SCALE && frame < 38 ) begin
            x = (pixel_col - icon_x) / SCALE;
            y = (pixel_row - icon_y) / SCALE;
            row_number = frame * 7 + y;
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
                7: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                8: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                9: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                10: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                11: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                12: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                13: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                14: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                15: begin
                    if (x == 0) color_index = 1'd1;
                end
                16: begin
                    if (x == 0) color_index = 1'd1;
                end
                17: begin
                    if (x == 0) color_index = 1'd1;
                end
                18: begin
                    if (x == 0) color_index = 1'd1;
                end
                19: begin
                    if (x == 0) color_index = 1'd1;
                end
                20: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                21: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                22: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                23: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                24: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                25: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                26: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                27: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                28: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                29: begin
                    if (x == 0) color_index = 1'd1;
                end
                30: begin
                    if (x == 0) color_index = 1'd1;
                end
                31: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                32: begin
                    if (x == 0) color_index = 1'd1;
                end
                33: begin
                    if (x == 0) color_index = 1'd1;
                end
                34: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                35: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                36: begin
                    if (x == 0) color_index = 1'd1;
                end
                37: begin
                    if (x == 0) color_index = 1'd1;
                end
                38: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                39: begin
                    if (x == 0) color_index = 1'd1;
                end
                40: begin
                    if (x == 0) color_index = 1'd1;
                end
                41: begin
                    if (x == 0) color_index = 1'd1;
                end
                42: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                43: begin
                    if (x == 0) color_index = 1'd1;
                end
                44: begin
                    if (x == 0) color_index = 1'd1;
                end
                45: begin
                    if (x == 0) color_index = 1'd1;
                    if (x >= 2 && x < 5) color_index = 1'd1;
                end
                46: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                47: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                48: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                49: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                50: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                51: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                52: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                53: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                54: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                55: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                56: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                57: begin
                    if (x == 2) color_index = 1'd1;
                end
                58: begin
                    if (x == 2) color_index = 1'd1;
                end
                59: begin
                    if (x == 2) color_index = 1'd1;
                end
                60: begin
                    if (x == 2) color_index = 1'd1;
                end
                61: begin
                    if (x == 2) color_index = 1'd1;
                end
                62: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                63: begin
                    if (x >= 2 && x < 5) color_index = 1'd1;
                end
                64: begin
                    if (x == 3) color_index = 1'd1;
                end
                65: begin
                    if (x == 3) color_index = 1'd1;
                end
                66: begin
                    if (x == 3) color_index = 1'd1;
                end
                67: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                68: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                69: begin
                    if (x >= 1 && x < 3) color_index = 1'd1;
                end
                70: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                71: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                72: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                end
                73: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                end
                74: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                end
                75: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                76: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                77: begin
                    if (x == 0) color_index = 1'd1;
                end
                78: begin
                    if (x == 0) color_index = 1'd1;
                end
                79: begin
                    if (x == 0) color_index = 1'd1;
                end
                80: begin
                    if (x == 0) color_index = 1'd1;
                end
                81: begin
                    if (x == 0) color_index = 1'd1;
                end
                82: begin
                    if (x == 0) color_index = 1'd1;
                end
                83: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                84: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                85: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                    if (x >= 3 && x < 5) color_index = 1'd1;
                end
                86: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                87: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                88: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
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
                    if (x >= 0 && x < 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                93: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                94: begin
                    if (x == 0) color_index = 1'd1;
                    if (x >= 3 && x < 5) color_index = 1'd1;
                end
                95: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                96: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                97: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                98: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                99: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                100: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                101: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                102: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                103: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                104: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                105: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                106: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                107: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                108: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                109: begin
                    if (x == 0) color_index = 1'd1;
                end
                110: begin
                    if (x == 0) color_index = 1'd1;
                end
                111: begin
                    if (x == 0) color_index = 1'd1;
                end
                112: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                113: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                114: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                115: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                116: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                117: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                118: begin
                    if (x >= 1 && x < 3) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                119: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                120: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                121: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                122: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                123: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                end
                124: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                125: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                126: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                127: begin
                    if (x == 0) color_index = 1'd1;
                end
                128: begin
                    if (x == 0) color_index = 1'd1;
                end
                129: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                130: begin
                    if (x == 4) color_index = 1'd1;
                end
                131: begin
                    if (x == 4) color_index = 1'd1;
                end
                132: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                133: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                134: begin
                    if (x == 2) color_index = 1'd1;
                end
                135: begin
                    if (x == 2) color_index = 1'd1;
                end
                136: begin
                    if (x == 2) color_index = 1'd1;
                end
                137: begin
                    if (x == 2) color_index = 1'd1;
                end
                138: begin
                    if (x == 2) color_index = 1'd1;
                end
                139: begin
                    if (x == 2) color_index = 1'd1;
                end
                140: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                141: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                142: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                143: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                144: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                145: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                146: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                147: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                148: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                149: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                150: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                151: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                152: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                153: begin
                    if (x == 2) color_index = 1'd1;
                end
                154: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                155: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                156: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                157: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                158: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                159: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                    if (x >= 3 && x < 5) color_index = 1'd1;
                end
                160: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                161: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                162: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                163: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                164: begin
                    if (x == 2) color_index = 1'd1;
                end
                165: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                166: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                167: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                168: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                169: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                170: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                171: begin
                    if (x == 2) color_index = 1'd1;
                end
                172: begin
                    if (x == 2) color_index = 1'd1;
                end
                173: begin
                    if (x == 2) color_index = 1'd1;
                end
                174: begin
                    if (x == 2) color_index = 1'd1;
                end
                175: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                176: begin
                    if (x == 4) color_index = 1'd1;
                end
                177: begin
                    if (x == 3) color_index = 1'd1;
                end
                178: begin
                    if (x == 2) color_index = 1'd1;
                end
                179: begin
                    if (x == 1) color_index = 1'd1;
                end
                180: begin
                    if (x == 0) color_index = 1'd1;
                end
                181: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                182: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                183: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                184: begin
                    if (x == 0) color_index = 1'd1;
                    if (x >= 3 && x < 5) color_index = 1'd1;
                end
                185: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                186: begin
                    if (x >= 0 && x < 2) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                187: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                188: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                189: begin
                    if (x == 2) color_index = 1'd1;
                end
                190: begin
                    if (x >= 1 && x < 3) color_index = 1'd1;
                end
                191: begin
                    if (x == 2) color_index = 1'd1;
                end
                192: begin
                    if (x == 2) color_index = 1'd1;
                end
                193: begin
                    if (x == 2) color_index = 1'd1;
                end
                194: begin
                    if (x == 2) color_index = 1'd1;
                end
                195: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                196: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                197: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                198: begin
                    if (x == 4) color_index = 1'd1;
                end
                199: begin
                    if (x == 3) color_index = 1'd1;
                end
                200: begin
                    if (x == 2) color_index = 1'd1;
                end
                201: begin
                    if (x == 1) color_index = 1'd1;
                end
                202: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                203: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                204: begin
                    if (x == 4) color_index = 1'd1;
                end
                205: begin
                    if (x == 4) color_index = 1'd1;
                end
                206: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                207: begin
                    if (x == 4) color_index = 1'd1;
                end
                208: begin
                    if (x == 4) color_index = 1'd1;
                end
                209: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                210: begin
                    if (x == 3) color_index = 1'd1;
                end
                211: begin
                    if (x >= 2 && x < 4) color_index = 1'd1;
                end
                212: begin
                    if (x == 1) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                213: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 3) color_index = 1'd1;
                end
                214: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                215: begin
                    if (x == 3) color_index = 1'd1;
                end
                216: begin
                    if (x == 3) color_index = 1'd1;
                end
                217: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                218: begin
                    if (x == 0) color_index = 1'd1;
                end
                219: begin
                    if (x == 0) color_index = 1'd1;
                end
                220: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                221: begin
                    if (x == 4) color_index = 1'd1;
                end
                222: begin
                    if (x == 4) color_index = 1'd1;
                end
                223: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                224: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                225: begin
                    if (x == 0) color_index = 1'd1;
                end
                226: begin
                    if (x == 0) color_index = 1'd1;
                end
                227: begin
                    if (x >= 0 && x < 4) color_index = 1'd1;
                end
                228: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                229: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                230: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                231: begin
                    if (x >= 0 && x < 5) color_index = 1'd1;
                end
                232: begin
                    if (x == 4) color_index = 1'd1;
                end
                233: begin
                    if (x == 3) color_index = 1'd1;
                end
                234: begin
                    if (x == 2) color_index = 1'd1;
                end
                235: begin
                    if (x == 1) color_index = 1'd1;
                end
                236: begin
                    if (x == 1) color_index = 1'd1;
                end
                237: begin
                    if (x == 1) color_index = 1'd1;
                end
                238: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                239: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                240: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                241: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                242: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                243: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                244: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                245: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                246: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                247: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                248: begin
                    if (x >= 1 && x < 5) color_index = 1'd1;
                end
                249: begin
                    if (x == 4) color_index = 1'd1;
                end
                250: begin
                    if (x == 4) color_index = 1'd1;
                end
                251: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                252: begin
                    if (x == 2) color_index = 1'd1;
                end
                253: begin
                    if (x == 2) color_index = 1'd1;
                end
                254: begin
                    if (x == 2) color_index = 1'd1;
                end
                255: begin
                    if (x == 2) color_index = 1'd1;
                end
                256: begin
                    if (x == 2) color_index = 1'd1;
                end
                258: begin
                    if (x == 2) color_index = 1'd1;
                end
                259: begin
                    if (x >= 1 && x < 4) color_index = 1'd1;
                end
                260: begin
                    if (x == 0) color_index = 1'd1;
                    if (x == 4) color_index = 1'd1;
                end
                261: begin
                    if (x == 4) color_index = 1'd1;
                end
                262: begin
                    if (x == 3) color_index = 1'd1;
                end
                263: begin
                    if (x == 2) color_index = 1'd1;
                end
                265: begin
                    if (x == 2) color_index = 1'd1;
                end
                default: color_index = 0;
            endcase
        end
    end

    always_comb begin
        {red, green, blue} = 12'h000;
        visible = 0;
        case (color_index)
            1'd1: begin {red, green, blue} = 12'hFFE; visible = 1; end
            default: begin {red, green, blue} = 12'h000; visible = 0; end
        endcase
    end
endmodule
