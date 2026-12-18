`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2026 10:24:42 AM
// Design Name: 
// Module Name: card_generator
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


module card_generator(
    input logic clk,
    input logic rst,
    output logic [3:0] card
    );
    
    always_ff @(posedge clk) begin
    
    if(rst == 1)
        card <= 1;
    
    else if(card == 13)
        card <= 1;
    
    else
        card <= card + 1;
    
    end
    
endmodule
