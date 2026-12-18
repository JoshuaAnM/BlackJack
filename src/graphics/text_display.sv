// A fixed-length ASCII message. Space is transparent.
module text_display #(parameter LENGTH = 8, parameter SCALE = 2) (
    input logic [10:0] pixel_row, pixel_col, icon_x, icon_y,
    input logic enable,
    input logic [8*LENGTH-1:0] message,
    input logic [11:0] color,
    output logic [3:0] red, green, blue,
    output logic visible
);
    integer char_number;
    logic [7:0] letter;
    logic [5:0] frame;
    logic [10:0] glyph_x;
    logic glyph_enable, glyph_on;
    logic [11:0] unused_rgb;
    always_comb begin
        char_number = 0;
        letter = 0;
        frame = 0;
        glyph_x = icon_x;
        glyph_enable = 0;
        if (enable && pixel_col >= icon_x &&
            pixel_col - icon_x < LENGTH*6*SCALE &&
            pixel_row >= icon_y && pixel_row - icon_y < 7*SCALE) begin
            char_number = (pixel_col - icon_x)/(6*SCALE);
            // Select one byte from the packed message, left to right.
            letter = message[8*(LENGTH-1-char_number) +: 8];
            glyph_x = icon_x + char_number*6*SCALE;
            if (letter >= 8'h41 && letter <= 8'h5A) begin
                frame = letter - 8'h41; glyph_enable = 1;
            end else if (letter >= 8'h30 && letter <= 8'h39) begin
                frame = letter - 8'h30 + 26; glyph_enable = 1;
            end else if (letter == 8'h21) begin
                frame = 36; glyph_enable = 1;
            end else if (letter == 8'h3F) begin
                frame = 37; glyph_enable = 1;
            end
        end
    end
    font_display #(.SCALE(SCALE)) glyph (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(glyph_x), .icon_y(icon_y), .enable(glyph_enable), .frame(frame),
        .red(unused_rgb[11:8]), .green(unused_rgb[7:4]), .blue(unused_rgb[3:0]), .visible(glyph_on));
    assign visible = glyph_on;
    assign {red,green,blue} = glyph_on ? color : 12'h000;
endmodule
