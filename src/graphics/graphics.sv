// Graphics only. No blackjack rules or betting calculations.
// Card 0 is in the least significant bits of each packed hand.
module graphics (
    input logic clk, rst, frame_tick,
    input logic [10:0] pixel_row, pixel_col,
    input logic video_on,
    input logic [15:0] chips, bet,
    input logic [7:0] chips_1, chips_5, chips_10, chips_25,
    input logic [7:0] bet_1, bet_5, bet_10, bet_25,
    input logic [5:0] player_total, dealer_total,
    input logic [2:0] player_count, dealer_count,
    input logic [23:0] player_ranks, dealer_ranks,
    input logic [11:0] player_suits, dealer_suits,
    input logic reveal,
    input logic [2:0] screen_state, // 0 bet, 1 deal, 2 player, 3 dealer, 4 win, 5 lose, 6 push
    input logic deal_start, deal_to_player,
    input logic [2:0] deal_slot,
    output logic deal_busy, deal_done,
    output logic [3:0] red, green, blue
);
    logic [10:0] moving_x, moving_y, target_x, target_y;
    assign target_x = 188 + deal_slot*68;
    assign target_y = deal_to_player ? 11'd455 : 11'd335;
    deal_animation animation (.clk(clk), .rst(rst), .frame_tick(frame_tick),
        .start(deal_start && deal_slot < 6), .target_x(target_x), .target_y(target_y),
        .card_x(moving_x), .card_y(moving_y), .busy(deal_busy), .done(deal_done));
    logic moving_to_player;
    logic [2:0] moving_slot;
    always_ff @(posedge clk) begin
        if (rst) begin
            moving_to_player <= 0;
            moving_slot <= 0;
        end else if (deal_start && !deal_busy && deal_slot < 6) begin
            moving_to_player <= deal_to_player;
            moving_slot <= deal_slot;
        end
    end
    logic [11:0] bg;
    table_draw background (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .red(bg[11:8]), .green(bg[7:4]), .blue(bg[3:0]));
    logic [11:0] yett_idle_rgb;
    logic yett_idle_on;
    yett_idle_display yett_idle (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd272), .icon_y(11'd40), .enable(!deal_busy),
        .red(yett_idle_rgb[11:8]), .green(yett_idle_rgb[7:4]), .blue(yett_idle_rgb[3:0]), .visible(yett_idle_on));
    logic [11:0] yett_dealing_rgb;
    logic yett_dealing_on;
    yett_dealing_display yett_dealing (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd272), .icon_y(11'd40), .enable(deal_busy),
        .red(yett_dealing_rgb[11:8]), .green(yett_dealing_rgb[7:4]), .blue(yett_dealing_rgb[3:0]), .visible(yett_dealing_on));
    logic [11:0] deck_rgb;
    logic deck_on;
    deck_display deck (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd600), .icon_y(11'd214), .enable(1'b1),
        .red(deck_rgb[11:8]), .green(deck_rgb[7:4]), .blue(deck_rgb[3:0]), .visible(deck_on));
    logic [2:0] slot;
    logic [10:0] hand_x;
    logic slot_on;
    logic [3:0] pr, dr;
    logic [1:0] ps, ds;
    always_comb begin
        slot = 0; hand_x = 188; slot_on = 0;
        if (pixel_col >= 188 && pixel_col < 596) begin
            slot = (pixel_col - 188)/68;
            hand_x = 188 + slot*68;
            slot_on = 1;
        end
        pr = player_ranks[slot*4 +: 4];
        dr = dealer_ranks[slot*4 +: 4];
        ps = player_suits[slot*2 +: 2];
        ds = dealer_suits[slot*2 +: 2];
    end
    logic [11:0] player_card_rgb;
    logic player_card_on;
    playing_card player_card (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(hand_x), .icon_y(11'd455), .enable(slot_on && slot < player_count && !(deal_busy && moving_to_player && slot == moving_slot)), .hidden(1'b0), .rank(pr), .suit(ps),
        .red(player_card_rgb[11:8]), .green(player_card_rgb[7:4]), .blue(player_card_rgb[3:0]), .visible(player_card_on));
    logic [11:0] dealer_card_rgb;
    logic dealer_card_on;
    playing_card dealer_card (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(hand_x), .icon_y(11'd335), .enable(slot_on && slot < dealer_count && !(deal_busy && !moving_to_player && slot == moving_slot)), .hidden(slot == 1 && !reveal), .rank(dr), .suit(ds),
        .red(dealer_card_rgb[11:8]), .green(dealer_card_rgb[7:4]), .blue(dealer_card_rgb[3:0]), .visible(dealer_card_on));
    logic [15:0] chips_count0;
    assign chips_count0 = chips_1;
    logic [11:0] chips_stack0_rgb;
    logic chips_stack0_on;
    chip_stack chips_stack0 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd24), .base_y(11'd515), .count(chips_count0), .denomination(2'd0),
        .red(chips_stack0_rgb[11:8]), .green(chips_stack0_rgb[7:4]), .blue(chips_stack0_rgb[3:0]), .visible(chips_stack0_on));
    logic [15:0] chips_count1;
    assign chips_count1 = chips_5;
    logic [11:0] chips_stack1_rgb;
    logic chips_stack1_on;
    chip_stack chips_stack1 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd62), .base_y(11'd515), .count(chips_count1), .denomination(2'd1),
        .red(chips_stack1_rgb[11:8]), .green(chips_stack1_rgb[7:4]), .blue(chips_stack1_rgb[3:0]), .visible(chips_stack1_on));
    logic [15:0] chips_count2;
    assign chips_count2 = chips_10;
    logic [11:0] chips_stack2_rgb;
    logic chips_stack2_on;
    chip_stack chips_stack2 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd100), .base_y(11'd515), .count(chips_count2), .denomination(2'd2),
        .red(chips_stack2_rgb[11:8]), .green(chips_stack2_rgb[7:4]), .blue(chips_stack2_rgb[3:0]), .visible(chips_stack2_on));
    logic [15:0] chips_count3;
    assign chips_count3 = chips_25;
    logic [11:0] chips_stack3_rgb;
    logic chips_stack3_on;
    chip_stack chips_stack3 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd138), .base_y(11'd515), .count(chips_count3), .denomination(2'd3),
        .red(chips_stack3_rgb[11:8]), .green(chips_stack3_rgb[7:4]), .blue(chips_stack3_rgb[3:0]), .visible(chips_stack3_on));
    logic [15:0] bet_count0;
    assign bet_count0 = bet_1;
    logic [11:0] bet_stack0_rgb;
    logic bet_stack0_on;
    chip_stack bet_stack0 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd620), .base_y(11'd515), .count(bet_count0), .denomination(2'd0),
        .red(bet_stack0_rgb[11:8]), .green(bet_stack0_rgb[7:4]), .blue(bet_stack0_rgb[3:0]), .visible(bet_stack0_on));
    logic [15:0] bet_count1;
    assign bet_count1 = bet_5;
    logic [11:0] bet_stack1_rgb;
    logic bet_stack1_on;
    chip_stack bet_stack1 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd658), .base_y(11'd515), .count(bet_count1), .denomination(2'd1),
        .red(bet_stack1_rgb[11:8]), .green(bet_stack1_rgb[7:4]), .blue(bet_stack1_rgb[3:0]), .visible(bet_stack1_on));
    logic [15:0] bet_count2;
    assign bet_count2 = bet_10;
    logic [11:0] bet_stack2_rgb;
    logic bet_stack2_on;
    chip_stack bet_stack2 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd696), .base_y(11'd515), .count(bet_count2), .denomination(2'd2),
        .red(bet_stack2_rgb[11:8]), .green(bet_stack2_rgb[7:4]), .blue(bet_stack2_rgb[3:0]), .visible(bet_stack2_on));
    logic [15:0] bet_count3;
    assign bet_count3 = bet_25;
    logic [11:0] bet_stack3_rgb;
    logic bet_stack3_on;
    chip_stack bet_stack3 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd734), .base_y(11'd515), .count(bet_count3), .denomination(2'd3),
        .red(bet_stack3_rgb[11:8]), .green(bet_stack3_rgb[7:4]), .blue(bet_stack3_rgb[3:0]), .visible(bet_stack3_on));
    logic [39:0] chips_text;
    assign chips_text[39:32] = 8'h30 + (chips/10000)%10;
    assign chips_text[31:24] = 8'h30 + (chips/1000)%10;
    assign chips_text[23:16] = 8'h30 + (chips/100)%10;
    assign chips_text[15:8] = 8'h30 + (chips/10)%10;
    assign chips_text[7:0] = 8'h30 + (chips/1)%10;
    logic [39:0] bet_text;
    assign bet_text[39:32] = 8'h30 + (bet/10000)%10;
    assign bet_text[31:24] = 8'h30 + (bet/1000)%10;
    assign bet_text[23:16] = 8'h30 + (bet/100)%10;
    assign bet_text[15:8] = 8'h30 + (bet/10)%10;
    assign bet_text[7:0] = 8'h30 + (bet/1)%10;
    logic [15:0] player_total_text;
    assign player_total_text[15:8] = 8'h30 + (player_total/10)%10;
    assign player_total_text[7:0] = 8'h30 + (player_total/1)%10;
    logic [15:0] dealer_total_text;
    assign dealer_total_text[15:8] = 8'h30 + (dealer_total/10)%10;
    assign dealer_total_text[7:0] = 8'h30 + (dealer_total/1)%10;
    logic [127:0] status_message;
    always_comb begin
        case (screen_state)
            0: status_message = " PLACE YOUR BET ";
            1: status_message = "    DEALING     ";
            2: status_message = "  HIT OR STAND  ";
            3: status_message = "  DEALER TURN   ";
            4: status_message = "  PLAYER WINS!  ";
            5: status_message = "  DEALER WINS!  ";
            6: status_message = "      PUSH      ";
            default: status_message = "                ";
        endcase
    end
    logic [11:0] title_rgb;
    logic title_on;
    text_display #(.LENGTH(19), .SCALE(3)) title (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd229), .icon_y(11'd12), .enable(1'b1), .message("BLACKJACK WITH YETT"), .color(12'hEC7),
        .red(title_rgb[11:8]), .green(title_rgb[7:4]), .blue(title_rgb[3:0]), .visible(title_on));
    logic [11:0] dealer_label_rgb;
    logic dealer_label_on;
    text_display #(.LENGTH(6), .SCALE(2)) dealer_label (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd188), .icon_y(11'd318), .enable(1'b1), .message("DEALER"), .color(12'hFFE),
        .red(dealer_label_rgb[11:8]), .green(dealer_label_rgb[7:4]), .blue(dealer_label_rgb[3:0]), .visible(dealer_label_on));
    logic [11:0] player_label_rgb;
    logic player_label_on;
    text_display #(.LENGTH(6), .SCALE(2)) player_label (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd188), .icon_y(11'd438), .enable(1'b1), .message("PLAYER"), .color(12'hFFE),
        .red(player_label_rgb[11:8]), .green(player_label_rgb[7:4]), .blue(player_label_rgb[3:0]), .visible(player_label_on));
    logic [11:0] player_score_rgb;
    logic player_score_on;
    text_display #(.LENGTH(2), .SCALE(2)) player_score (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd270), .icon_y(11'd438), .enable(1'b1), .message(player_total_text), .color(12'hFFE),
        .red(player_score_rgb[11:8]), .green(player_score_rgb[7:4]), .blue(player_score_rgb[3:0]), .visible(player_score_on));
    logic [11:0] dealer_score_rgb;
    logic dealer_score_on;
    text_display #(.LENGTH(2), .SCALE(2)) dealer_score (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd270), .icon_y(11'd318), .enable(reveal), .message(dealer_total_text), .color(12'hFFE),
        .red(dealer_score_rgb[11:8]), .green(dealer_score_rgb[7:4]), .blue(dealer_score_rgb[3:0]), .visible(dealer_score_on));
    logic [11:0] chips_label_rgb;
    logic chips_label_on;
    text_display #(.LENGTH(5), .SCALE(2)) chips_label (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd24), .icon_y(11'd423), .enable(1'b1), .message("CHIPS"), .color(12'hFFE),
        .red(chips_label_rgb[11:8]), .green(chips_label_rgb[7:4]), .blue(chips_label_rgb[3:0]), .visible(chips_label_on));
    logic [11:0] bet_label_rgb;
    logic bet_label_on;
    text_display #(.LENGTH(3), .SCALE(2)) bet_label (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd620), .icon_y(11'd423), .enable(1'b1), .message("BET"), .color(12'hFFE),
        .red(bet_label_rgb[11:8]), .green(bet_label_rgb[7:4]), .blue(bet_label_rgb[3:0]), .visible(bet_label_on));
    logic [11:0] chips_number_rgb;
    logic chips_number_on;
    text_display #(.LENGTH(5), .SCALE(2)) chips_number (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd24), .icon_y(11'd442), .enable(1'b1), .message(chips_text), .color(12'hFFE),
        .red(chips_number_rgb[11:8]), .green(chips_number_rgb[7:4]), .blue(chips_number_rgb[3:0]), .visible(chips_number_on));
    logic [11:0] bet_number_rgb;
    logic bet_number_on;
    text_display #(.LENGTH(5), .SCALE(2)) bet_number (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd620), .icon_y(11'd442), .enable(1'b1), .message(bet_text), .color(12'hFFE),
        .red(bet_number_rgb[11:8]), .green(bet_number_rgb[7:4]), .blue(bet_number_rgb[3:0]), .visible(bet_number_on));
    logic [11:0] chips_label0_rgb;
    logic chips_label0_on;
    text_display #(.LENGTH(1), .SCALE(1)) chips_label0 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd28), .icon_y(11'd545), .enable(1'b1), .message("1"), .color(12'hFFE),
        .red(chips_label0_rgb[11:8]), .green(chips_label0_rgb[7:4]), .blue(chips_label0_rgb[3:0]), .visible(chips_label0_on));
    logic [11:0] bet_label0_rgb;
    logic bet_label0_on;
    text_display #(.LENGTH(1), .SCALE(1)) bet_label0 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd624), .icon_y(11'd545), .enable(1'b1), .message("1"), .color(12'hFFE),
        .red(bet_label0_rgb[11:8]), .green(bet_label0_rgb[7:4]), .blue(bet_label0_rgb[3:0]), .visible(bet_label0_on));
    logic [11:0] chips_label1_rgb;
    logic chips_label1_on;
    text_display #(.LENGTH(1), .SCALE(1)) chips_label1 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd66), .icon_y(11'd545), .enable(1'b1), .message("5"), .color(12'hFFE),
        .red(chips_label1_rgb[11:8]), .green(chips_label1_rgb[7:4]), .blue(chips_label1_rgb[3:0]), .visible(chips_label1_on));
    logic [11:0] bet_label1_rgb;
    logic bet_label1_on;
    text_display #(.LENGTH(1), .SCALE(1)) bet_label1 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd662), .icon_y(11'd545), .enable(1'b1), .message("5"), .color(12'hFFE),
        .red(bet_label1_rgb[11:8]), .green(bet_label1_rgb[7:4]), .blue(bet_label1_rgb[3:0]), .visible(bet_label1_on));
    logic [11:0] chips_label2_rgb;
    logic chips_label2_on;
    text_display #(.LENGTH(2), .SCALE(1)) chips_label2 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd104), .icon_y(11'd545), .enable(1'b1), .message("10"), .color(12'hFFE),
        .red(chips_label2_rgb[11:8]), .green(chips_label2_rgb[7:4]), .blue(chips_label2_rgb[3:0]), .visible(chips_label2_on));
    logic [11:0] bet_label2_rgb;
    logic bet_label2_on;
    text_display #(.LENGTH(2), .SCALE(1)) bet_label2 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd700), .icon_y(11'd545), .enable(1'b1), .message("10"), .color(12'hFFE),
        .red(bet_label2_rgb[11:8]), .green(bet_label2_rgb[7:4]), .blue(bet_label2_rgb[3:0]), .visible(bet_label2_on));
    logic [11:0] chips_label3_rgb;
    logic chips_label3_on;
    text_display #(.LENGTH(2), .SCALE(1)) chips_label3 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd142), .icon_y(11'd545), .enable(1'b1), .message("25"), .color(12'hFFE),
        .red(chips_label3_rgb[11:8]), .green(chips_label3_rgb[7:4]), .blue(chips_label3_rgb[3:0]), .visible(chips_label3_on));
    logic [11:0] bet_label3_rgb;
    logic bet_label3_on;
    text_display #(.LENGTH(2), .SCALE(1)) bet_label3 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd738), .icon_y(11'd545), .enable(1'b1), .message("25"), .color(12'hFFE),
        .red(bet_label3_rgb[11:8]), .green(bet_label3_rgb[7:4]), .blue(bet_label3_rgb[3:0]), .visible(bet_label3_on));
    logic [11:0] status_rgb;
    logic status_on;
    text_display #(.LENGTH(16), .SCALE(2)) status (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(11'd304), .icon_y(11'd560), .enable(1'b1), .message(status_message), .color(12'hEC7),
        .red(status_rgb[11:8]), .green(status_rgb[7:4]), .blue(status_rgb[3:0]), .visible(status_on));
    logic [11:0] moving_card_rgb;
    logic moving_card_on;
    playing_card moving_card (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(moving_x), .icon_y(moving_y), .enable(deal_busy), .hidden(1'b1), .rank(4'd1), .suit(2'd0),
        .red(moving_card_rgb[11:8]), .green(moving_card_rgb[7:4]), .blue(moving_card_rgb[3:0]), .visible(moving_card_on));
    always_comb begin
        {red,green,blue} = bg;
        if (yett_idle_on) {red,green,blue} = yett_idle_rgb;
        if (yett_dealing_on) {red,green,blue} = yett_dealing_rgb;
        if (deck_on) {red,green,blue} = deck_rgb;
        if (player_card_on) {red,green,blue} = player_card_rgb;
        if (dealer_card_on) {red,green,blue} = dealer_card_rgb;
        if (chips_stack0_on) {red,green,blue} = chips_stack0_rgb;
        if (chips_stack1_on) {red,green,blue} = chips_stack1_rgb;
        if (chips_stack2_on) {red,green,blue} = chips_stack2_rgb;
        if (chips_stack3_on) {red,green,blue} = chips_stack3_rgb;
        if (bet_stack0_on) {red,green,blue} = bet_stack0_rgb;
        if (bet_stack1_on) {red,green,blue} = bet_stack1_rgb;
        if (bet_stack2_on) {red,green,blue} = bet_stack2_rgb;
        if (bet_stack3_on) {red,green,blue} = bet_stack3_rgb;
        if (title_on) {red,green,blue} = title_rgb;
        if (dealer_label_on) {red,green,blue} = dealer_label_rgb;
        if (player_label_on) {red,green,blue} = player_label_rgb;
        if (player_score_on) {red,green,blue} = player_score_rgb;
        if (dealer_score_on) {red,green,blue} = dealer_score_rgb;
        if (chips_label_on) {red,green,blue} = chips_label_rgb;
        if (bet_label_on) {red,green,blue} = bet_label_rgb;
        if (chips_number_on) {red,green,blue} = chips_number_rgb;
        if (bet_number_on) {red,green,blue} = bet_number_rgb;
        if (chips_label0_on) {red,green,blue} = chips_label0_rgb;
        if (bet_label0_on) {red,green,blue} = bet_label0_rgb;
        if (chips_label1_on) {red,green,blue} = chips_label1_rgb;
        if (bet_label1_on) {red,green,blue} = bet_label1_rgb;
        if (chips_label2_on) {red,green,blue} = chips_label2_rgb;
        if (bet_label2_on) {red,green,blue} = bet_label2_rgb;
        if (chips_label3_on) {red,green,blue} = chips_label3_rgb;
        if (bet_label3_on) {red,green,blue} = bet_label3_rgb;
        if (status_on) {red,green,blue} = status_rgb;
        if (moving_card_on) {red,green,blue} = moving_card_rgb;
        if (!video_on) {red,green,blue} = 12'h000;
    end
endmodule
