// Rank is 1=A, 2..10, 11=J, 12=Q, 13=K. Suit: H,D,S,C.
module playing_card (
    input logic [10:0] pixel_row, pixel_col, icon_x, icon_y,
    input logic enable, hidden,
    input logic [3:0] rank,
    input logic [1:0] suit,
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [11:0] face_rgb, rank_rgb, suit_rgb;
    logic face_on, rank_on, suit_on;
    logic [3:0] rank_frame;
    logic [10:0] rank_x, rank_y, suit_x, suit_y;
    assign rank_frame = rank - 4'd1;
    assign rank_x = icon_x + 11'd8;
    assign rank_y = icon_y + 11'd8;
    assign suit_x = icon_x + 11'd19;
    assign suit_y = icon_y + 11'd42;
    card_display face (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(icon_y), .enable(enable), .frame(hidden),
        .red(face_rgb[11:8]), .green(face_rgb[7:4]), .blue(face_rgb[3:0]), .visible(face_on));
    rank_display rank_sprite (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(rank_x), .icon_y(rank_y), .enable(enable && !hidden && rank >= 1 && rank <= 13), .frame(rank_frame),
        .red(rank_rgb[11:8]), .green(rank_rgb[7:4]), .blue(rank_rgb[3:0]), .visible(rank_on));
    suit_display suit_sprite (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(suit_x), .icon_y(suit_y), .enable(enable && !hidden), .frame(suit),
        .red(suit_rgb[11:8]), .green(suit_rgb[7:4]), .blue(suit_rgb[3:0]), .visible(suit_on));
    always_comb begin
        visible = face_on;
        {red,green,blue} = face_rgb;
        if (face_on && rank_on) begin
            if (suit == 0 || suit == 1) {red,green,blue} = 12'hB23;
            else {red,green,blue} = rank_rgb;
        end
        if (face_on && suit_on) {red,green,blue} = suit_rgb;
    end
endmodule
