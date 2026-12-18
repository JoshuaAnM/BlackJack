`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/08/2026 01:02:59 PM
// Design Name: 
// Module Name: game_logic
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


module game_logic(
input logic v_sync,
    input logic rst,
    input logic [3:0] card,
    input logic start,
    input logic hit,
    input logic stand,
    input logic [15:0] bet_total,

    output logic [4:0] player_total,
    output logic [4:0] dealer_total,
    output logic [1:0] winner,
    output logic betting_on,
    output logic [3:0] player_card1,
    output logic [3:0] player_card2,
    output logic [3:0] player_card3,
    output logic [3:0] player_card4,
    output logic [3:0] player_card5,
    output logic [3:0] player_card6,

    output logic [3:0] dealer_card1,
    output logic [3:0] dealer_card2,
    output logic [3:0] dealer_card3,
    output logic [3:0] dealer_card4,
    output logic [3:0] dealer_card5,
    output logic [3:0] dealer_card6,

    output logic [2:0] player_count,
    output logic [2:0] dealer_count,
    output logic reveal,
    output logic dealing,
    output logic deal_to_player,
    output logic deal_to_dealer,
    output logic [2:0] screen_state
);

    logic [3:0] card_value;
    logic [4:0] player_sum;
    logic [4:0] dealer_sum;
    logic player_ace;
    logic dealer_ace;
    logic [2:0] deal_count;
    logic old_hit;
    logic [4:0] deal_timer;
    logic old_start;

    always_comb begin 
    
    if(card > 10)
        card_value = 10;
        
    else
        card_value = card;
    
  end  
  
  always_comb begin
  
    if(player_ace == 1 && player_sum + 10 <= 21) 
        player_total = player_sum + 10;
    
    else
    player_total = player_sum;
  
    if(dealer_ace == 1 && dealer_sum + 10 <= 21) 
        dealer_total = dealer_sum + 10;
    
    else
    dealer_total = dealer_sum;

    end
    
    typedef enum logic [2:0]{
    BETTING,
    DEAL,
    PLAYER,
    DEALER,
    RESULT
    } state_t;
    
    state_t present_state, next_state;
    
    always_ff @(posedge v_sync) begin
    
    if (rst == 1)
    present_state <= BETTING;
    
    else
    present_state <= next_state;
    
    end
    
    always_comb begin
    
        next_state = present_state;
        
        case(present_state)
        
        BETTING: begin
        
        if(bet_total > 0 && start == 1 && old_start == 0)
        next_state = DEAL;
        
        else
        next_state = BETTING;
        end
        
        DEAL: begin
        if(deal_count == 4)
        next_state = PLAYER;
        
        else
        next_state = DEAL;
        end
        
        PLAYER: begin
        if(player_total > 21)
        next_state = RESULT;
        
        else if (stand == 1 || player_total == 21 || player_count == 6)
        next_state = DEALER;
        
        else
        next_state = PLAYER;
        end
        
        DEALER: begin
        if(dealer_total >= 17 || dealer_count == 6)
        next_state = RESULT;
        
        else
        next_state = DEALER;
        end
        
        RESULT: begin
        if(start == 1 && old_start == 0)
        next_state = BETTING;
        
        else
        next_state = RESULT;
        end
        
        default: next_state = BETTING;
        
        endcase
   end
   
   always_comb begin
   winner = 2'b00;
   
   if(present_state == RESULT) begin
   
   if(player_total > 21)
       winner = 2'b10;
   
   else if(dealer_total > 21)
       winner = 2'b01;
    
   else if(player_total > dealer_total)
       winner = 2'b01;
   
   else if(dealer_total > player_total)
           winner = 2'b10;
           
   else 
       winner = 2'b11;
   end
  end 
  
  assign betting_on =  (present_state == BETTING);
  assign reveal = (present_state == DEALER || present_state == RESULT);
  
  always_comb begin

    case(present_state)

        BETTING: screen_state = 0;

        DEAL: screen_state = 1;

        PLAYER: screen_state = 2;

        DEALER: screen_state = 3;

        RESULT: begin

            if(winner == 2'b01)
                screen_state = 4;

            else if(winner == 2'b10)
                screen_state = 5;

            else if(winner == 2'b11)
                screen_state = 6;

            else
                screen_state = 0;

        end

        default: screen_state = 0;

    endcase

end
  
  always_comb begin

    deal_to_player = 0;
    deal_to_dealer = 0;

    if (present_state == DEAL && deal_count < 4) begin

        if (deal_count == 0 || deal_count == 2)
            deal_to_player = 1;
        else
            deal_to_dealer = 1;

    end

    else if (present_state == PLAYER) begin

        if (hit == 1 && old_hit == 0 &&
            player_total < 21 && stand == 0 &&
            player_count < 6)
            deal_to_player = 1;

    end

    else if (present_state == DEALER) begin

        if (dealer_total < 17 && dealer_count < 6)
            deal_to_dealer = 1;

    end
end

    assign dealing = (deal_to_player || deal_to_dealer);
  
  always_ff@(posedge v_sync) begin
    
    old_hit <= hit;
    old_start <= start;
    
  end
  
  always_ff@(posedge v_sync) begin
    
    if(rst == 1 || present_state == BETTING) begin
          
          player_sum <= 0;
          dealer_sum <= 0;
          player_ace <= 0;
          dealer_ace <= 0;
          deal_count <= 0;
          player_card1 <= 0;
          player_card2 <= 0;
          player_card3 <= 0;
          player_card4 <= 0;
          player_card5 <= 0;
          player_card6 <= 0;
          dealer_card1 <= 0;
          dealer_card2 <= 0;
          dealer_card3 <= 0;
          dealer_card4 <= 0;
          dealer_card5 <= 0;
          dealer_card6 <= 0;
          player_count <= 0;
          dealer_count <= 0;

    end
    
    else if(present_state == DEAL && deal_count < 4  && deal_timer == 29) begin
        
        if(deal_count == 0 || deal_count == 2) begin
        
            player_sum <= player_sum + card_value;
            
           if(card_value == 1) 
                
                player_ace <= 1;
                
           if (deal_count == 0)
            
            player_card1 <= card;
        
           else
            
            player_card2 <= card;
            player_count <= player_count + 1;
            
       end
       
        else begin
         
            dealer_sum <= dealer_sum + card_value;
            
           if(card_value == 1) 
                
                dealer_ace <= 1;
                
           if (deal_count == 1)
            
                dealer_card1 <= card;
           else
            
                dealer_card2 <= card;
                dealer_count <= dealer_count + 1;
 
       end
       
       deal_count <= deal_count + 1;
       end
   
     else if(present_state == PLAYER) begin
     
        if(hit == 1 && old_hit == 0 && player_total < 21 && 
        stand == 0 && player_count < 6) begin
        
        player_sum <= player_sum + card_value;
        
        if(card_value == 1) 
            
            player_ace <= 1;
           
         case (player_count)

            2: player_card3 <= card;
            3: player_card4 <= card;
            4: player_card5 <= card;
            5: player_card6 <= card;

        endcase 
        
        player_count <= player_count + 1;
        
       end 
      end
     
     else if(present_state == DEALER) begin
     
     if(dealer_total < 17 && deal_timer == 29 && dealer_count < 6) begin
     
        dealer_sum <= dealer_sum + card_value;
        
     if(card_value == 1)
        
        dealer_ace <= 1;
        
       case (dealer_count)

            2: dealer_card3 <= card;
            3: dealer_card4 <= card;
            4: dealer_card5 <= card;
            5: dealer_card6 <= card;

        endcase

        dealer_count <= dealer_count + 1;
                
    end  
  end
 end 
 
    always_ff@(posedge v_sync) begin
    
    if (rst == 1)
        deal_timer <= 0;

    else if ((present_state == DEAL && deal_count < 4) || 
    (present_state == DEALER && dealer_total < 17&& dealer_count < 6)) begin

       if(deal_timer == 29)
       
       deal_timer <= 0;
       
       else
       
       deal_timer <= deal_timer + 1;  
   end
   
    else
        deal_timer <= 0;
    end

endmodule
