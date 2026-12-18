`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/12/2026 12:26:15 PM
// Design Name: 
// Module Name: blackjack
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module blackjack(
    input CLK100MHZ,
    input BTNC,
    input BTNL,
    input BTNR,
    input BTNU,
    input BTND,
    input [3:0] SW,
    output logic VGA_HS,
    output logic VGA_VS,
    output logic [3:0] VGA_R,
    output logic [3:0] VGA_G,
    output logic [3:0] VGA_B
    );
    
    logic v_sync;
    logic [3:0] card;
    logic [3:0] card_sample;
    logic [1:0] winner;
    logic betting_on;
    logic [4:0] player_total;
    logic [4:0] dealer_total;
    logic [9:0] chips_total;
    logic [15:0] bet_total;
    logic [7:0] chips_1;
    logic [7:0] chips_5;
    logic [7:0] chips_10;
    logic [7:0] chips_25;
    logic [7:0] bet_1;
    logic [7:0] bet_5;
    logic [7:0] bet_10;
    logic [7:0] bet_25;
    logic [3:0] player_card1;
    logic [3:0] player_card2;
    logic [3:0] player_card3;
    logic [3:0] player_card4;
    logic [3:0] player_card5;
    logic [3:0] player_card6;
    logic [3:0] dealer_card1;
    logic [3:0] dealer_card2;
    logic [3:0] dealer_card3;
    logic [3:0] dealer_card4;
    logic [3:0] dealer_card5;
    logic [3:0] dealer_card6;
    logic [2:0] player_count;
    logic [2:0] dealer_count;
    logic reveal;
    logic dealing;
    logic deal_to_player;
    logic deal_to_dealer;
    logic pixel_clk;
    logic [10:0] pixel_row;
    logic [10:0] pixel_col;
    logic video_on;
    logic [3:0] red;
    logic [3:0] green;
    logic [3:0] blue;
    logic [2:0] screen_state;
    logic [23:0] player_ranks;
    logic [23:0] dealer_ranks;
    logic [11:0] player_suits;
    logic [11:0] dealer_suits;
    logic frame_tick;
    logic old_v_sync;
    logic deal_start;
    logic [2:0] deal_slot;  
    logic deal_busy;
    logic deal_done;
    logic [2:0] old_player_count;
    logic [2:0] old_dealer_count;
    logic animation_to_player;
    
    card_generator card_gen (
    .clk(CLK100MHZ),
    .rst(BTND),
    .card(card)
    );
    
    always_ff @(negedge v_sync) begin

    if(BTND == 1)
        card_sample <= 1;

    else
        card_sample <= card;

    end
    
    betting bet_module (
    .v_sync(v_sync),
    .rst(BTND),
    .betting_on(betting_on),
    .sw(SW),
    .winner(winner),
    .clear_bet(BTNU),

    .chips_1(chips_1),
    .chips_5(chips_5),
    .chips_10(chips_10),
    .chips_25(chips_25),
    .chips_total(chips_total),

    .bet_1(bet_1),
    .bet_5(bet_5),
    .bet_10(bet_10),
    .bet_25(bet_25),
    .bet_total(bet_total)
    );
    
    game_logic game (
    
    .v_sync(v_sync),
    .rst(BTND),
    .card(card_sample),
    .start(BTNC),
    .hit(BTNL && !deal_busy),
    .stand(BTNR && !deal_busy),
    .bet_total(bet_total),

    .player_total(player_total),
    .dealer_total(dealer_total),
    .winner(winner),
    .betting_on(betting_on),

    .player_card1(player_card1),
    .player_card2(player_card2),
    .player_card3(player_card3),
    .player_card4(player_card4),
    .player_card5(player_card5),
    .player_card6(player_card6),

    .dealer_card1(dealer_card1),
    .dealer_card2(dealer_card2),
    .dealer_card3(dealer_card3),
    .dealer_card4(dealer_card4),
    .dealer_card5(dealer_card5),
    .dealer_card6(dealer_card6),

    .player_count(player_count),
    .dealer_count(dealer_count),

    .reveal(reveal),
    .dealing(dealing),
    .deal_to_player(deal_to_player),
    .deal_to_dealer(deal_to_dealer),
    .screen_state(screen_state)
    );
    
    clk_wiz_0 clk_wiz_inst_0 (
    .clk_in1(CLK100MHZ),
    .clk_out1(pixel_clk)
    );
    
    vga_sync vga_driver (
    .pixel_clk(pixel_clk),

    .red_in(red),
    .green_in(green),
    .blue_in(blue),

    .red_out(VGA_R),
    .green_out(VGA_G),
    .blue_out(VGA_B),

    .pixel_row(pixel_row),
    .pixel_col(pixel_col),

    .hsync(VGA_HS),
    .vsync(v_sync)
    );

    assign VGA_VS = v_sync;
    
    assign player_ranks = {
        player_card6,
        player_card5,
        player_card4,
        player_card3,
        player_card2,
        player_card1
    };

    assign dealer_ranks = {
        dealer_card6,
        dealer_card5,
        dealer_card4,
        dealer_card3,
        dealer_card2,
        dealer_card1
    };
    
    assign player_suits = {
        2'd1,
        2'd0,
        2'd3,
        2'd2,
        2'd1,
        2'd0
    };

    assign dealer_suits = {
        2'd3,
        2'd2,
        2'd1,
        2'd0,
        2'd3,
        2'd2
    };
    
    always_ff @(posedge pixel_clk) begin
    
    if(BTND == 1)
        
        old_v_sync <= 0;
    
    else
        
        old_v_sync <= v_sync;
    
    end

    assign frame_tick = (v_sync == 1 && old_v_sync == 0);
    
    assign video_on = (pixel_col < 800 && pixel_row < 600);
    
    always_ff @(posedge pixel_clk) begin

    if(BTND == 1) begin

        old_player_count <= 0;
        old_dealer_count <= 0;

    end

    else begin

        old_player_count <= player_count;
        old_dealer_count <= dealer_count;

    end
  end
  
    always_comb begin

    deal_start = 0;
    deal_slot = 0;
    animation_to_player = 0;

    if(deal_busy == 0 && BTND == 0) begin

        if(player_count > old_player_count) begin

            deal_start = 1;
            deal_slot = player_count - 1;
            animation_to_player = 1;

        end

        else if(dealer_count > old_dealer_count) begin

            deal_start = 1;
            deal_slot = dealer_count - 1;
            animation_to_player = 0;

        end
      end
    end
    
    graphics graphics_module (
    
    .clk(pixel_clk),
    .rst(BTND),
    .frame_tick(frame_tick),
    .pixel_row(pixel_row),
    .pixel_col(pixel_col),
    .video_on(video_on),
    
    .chips({6'b000000, chips_total}),
    .bet(bet_total),
    .chips_1(chips_1),
    .chips_5(chips_5),
    .chips_10(chips_10),
    .chips_25(chips_25),
   
    .bet_1(bet_1),
    .bet_5(bet_5),
    .bet_10(bet_10),
    .bet_25(bet_25),
   
    .player_total({1'b0, player_total}),
    .dealer_total({1'b0, dealer_total}),
    .player_count(player_count),
    .dealer_count(dealer_count),
    .player_ranks(player_ranks),
    .dealer_ranks(dealer_ranks),
    .player_suits(player_suits),
    .dealer_suits(dealer_suits),
   
    .reveal(reveal),
    .screen_state(screen_state),
   
    .deal_start(deal_start),
    .deal_to_player(animation_to_player),
    .deal_slot(deal_slot),
    .deal_busy(deal_busy),
    .deal_done(deal_done),
   
    .red(red),
    .green(green),
    .blue(blue)
    );
    
endmodule
