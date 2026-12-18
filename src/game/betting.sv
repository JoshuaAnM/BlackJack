`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 12:43:36 PM
// Design Name: 
// Module Name: betting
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


module betting(
   input logic v_sync,
   input logic rst,
   input logic betting_on,
   input logic [3:0] sw,
   input logic [1:0] winner,
   input logic clear_bet,

    output logic [7:0] chips_1,
    output logic [7:0] chips_5,
    output logic [7:0] chips_10,
    output logic [7:0] chips_25,
    output logic [9:0] chips_total,

    output logic [7:0] bet_1,
    output logic [7:0] bet_5,
    output logic [7:0] bet_10,
    output logic [7:0] bet_25,
    output logic [15:0] bet_total
);

    logic [3:0] old_sw;
    
    always_ff @(posedge v_sync) begin
        old_sw <= sw; 
    end
    
    always_ff @(posedge v_sync) begin
        
        if(rst == 1)begin
        chips_1 <= 6;
        chips_5 <= 6; 
        chips_10 <= 6; 
        chips_25 <= 6;
          
        bet_1 <= 0;
        bet_5 <= 0;
        bet_10 <= 0;
        bet_25 <= 0;
     end
     
     else if(winner == 2'b01) begin
        chips_1 <= chips_1 + (bet_1 *2);
        chips_5 <= chips_5 + (bet_5 * 2);
        chips_10 <= chips_10 + (bet_10 * 2);
        chips_25 <= chips_25 + (bet_25 * 2);
        
        bet_1 <= 0;
        bet_5 <= 0;
        bet_10 <= 0;
        bet_25 <= 0;
     end
     
     else if (winner == 2'b10) begin
        bet_1 <= 0;
        bet_5 <= 0;
        bet_10 <= 0;
        bet_25 <= 0;
      end
      
     else if(winner == 2'b11) begin
        chips_1  <= chips_1  + bet_1;
        chips_5  <= chips_5  + bet_5;
        chips_10 <= chips_10 + bet_10;
        chips_25 <= chips_25 + bet_25;
     
        bet_1 <= 0;
        bet_5 <= 0;
        bet_10 <= 0;
        bet_25 <= 0;
     end
      
     else if(betting_on == 1) begin
     
        if(clear_bet == 1) begin
          chips_1 <= chips_1 + bet_1;
          chips_5  <= chips_5  + bet_5;
          chips_10 <= chips_10 + bet_10;
          chips_25 <= chips_25 + bet_25;
          
          bet_1 <= 0;
          bet_5 <= 0;
          bet_10 <= 0;
          bet_25 <= 0;
        end
        
        else begin
        
        if(sw[0] == 1 && old_sw[0] == 0 && chips_1 >= 1) begin
            bet_1 <= bet_1 + 1;
            chips_1 <= chips_1 - 1;
        end
     
        if(sw[1] == 1 && old_sw[1] == 0 && chips_5 >= 1) begin
            bet_5 <= bet_5 + 1;
            chips_5 <= chips_5 - 1;  
        end
   
        if(sw[2] == 1 && old_sw[2] == 0 && chips_10 >= 1) begin
            bet_10 <= bet_10 + 1;
            chips_10 <= chips_10 - 1;  
        end
        
        if(sw[3] == 1 && old_sw[3] == 0 && chips_25 >= 1) begin
            bet_25 <= bet_25 + 1;
            chips_25 <= chips_25 - 1;  
        end
      end
    end
  end
    
    assign chips_total = chips_1 + chips_5 + chips_10 + chips_25;
    assign bet_total = bet_1 + bet_5 * 5 + bet_10 * 10 + bet_25 * 25;
    
    
endmodule