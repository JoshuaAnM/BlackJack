`timescale 1ns / 1ps

// Retrospective FSM example created with ChatGPT after project completion.
// This is not historical starter code and was not used to build the game.
// It is provided only to illustrate a basic controller for comparison.
// Do not add this module to the final Vivado project.

module blackjack_fsm_example(
    input logic frame_clk,
    input logic rst,
    input logic start,
    input logic deal_done,
    input logic stand,
    input logic dealer_done,
    output logic [2:0] state
);

    typedef enum logic [2:0] {
        BETTING, DEAL, PLAYER, DEALER, RESULT
    } state_t;

    state_t present_state, next_state;

    always_ff @(posedge frame_clk) begin
        if (rst == 1)
            present_state <= BETTING;
        else
            present_state <= next_state;
    end

    always_comb begin
        next_state = present_state;

        case (present_state)
            BETTING: if (start == 1)
                         next_state = DEAL;

            DEAL:    if (deal_done == 1)
                         next_state = PLAYER;

            PLAYER:  if (stand == 1)
                         next_state = DEALER;

            DEALER:  if (dealer_done == 1)
                         next_state = RESULT;

            RESULT:  if (start == 1)
                         next_state = BETTING;

            default: next_state = BETTING;
        endcase
    end

    assign state = present_state;

endmodule
