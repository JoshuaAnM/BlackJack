# Blackjack with Yett

**CPE 487 — Digital System Design | Fall 2026**  
Joshua An and David Huang | Stevens Institute of Technology

We pledge our honor that we have abided by the Stevens Honor System.

![Blackjack running on the VGA monitor](docs/blackjack-demo.jpg)

*The betting screen running on our Nexys A7. The player starts with 24 chips, six of each denomination*

**Gameplay demonstration:** [Watch the video (MP4)](docs/blackjack-gameplay.mp4)

## Project Description

This project is a single-player Blackjack game implemented in SystemVerilog on the Digilent Nexys A7-100T FPGA board. The game is displayed on a monitor using VGA output, and the player interacts with the game using the switches and push buttons on the Nexys A7 board

The objective of the game is to obtain a hand value closer to 21 than the dealer without exceeding 21. The player can place bets using virtual poker chips, hit to receive another card, or stand to end their turn

To make the game more interactive and personalized, a pixelated version of Professor Bernard Yett was created to act as the Blackjack dealer. The dealer has two different poses, allowing the character to switch between an idle position and a dealing position throughout gameplay

The display includes the dealer, playing cards, a card deck, poker chips, the player's chip balance, current bet, hand totals, and game status messages

## Required Hardware and Software

- Digilent Nexys A7-100T FPGA Board
- Micro USB Cable
- VGA Cable or VGA-to-HDMI Adapter
- Monitor or TV
- AMD Vivado Design Suite
- Piskel Pixel Art Editor
- Visual Studio Code
- Python with Pillow

Piskel, Visual Studio Code, and Python were used during the graphics development process and are not required to run the game on the FPGA

## Board Inputs and Outputs

All controls use the buttons and switches on the Nexys A7. The game does not require a keyboard or mouse

| Board input | Function |
| --- | --- |
| `BTNC` | Start the hand after placing a bet; return to betting after the result |
| `BTNL` | Hit (receive another card) |
| `BTNR` | Stand (end the player's turn) |
| `BTNU` | Clear the current bet and return the chips |
| `BTND` | Reset the game and chip inventory |
| `SW[0]` | Bet one 1-value chip |
| `SW[1]` | Bet one 5-value chip |
| `SW[2]` | Bet one 10-value chip |
| `SW[3]` | Bet one 25-value chip |

To add another chip, flip its switch back down and then up again. A bet must be greater than zero before starting a hand

| Board output | Function |
| --- | --- |
| `VGA_HS`, `VGA_VS` | Horizontal and vertical synchronization |
| `VGA_R[3:0]`, `VGA_G[3:0]`, `VGA_B[3:0]` | 12-bit RGB color for the 800 × 600 display |

The VGA port is used to show the cards, dealer, chip inventory, wager, hand totals and result. We therefore did not need a separate seven-segment display

## Game Logic

We split the project into two major parts: the Blackjack logic and the VGA graphics. The top level module brings the two parts together. The main state machine and betting registers update on the vertical-sync clock, and the graphics operate on the pixel clock


### Finite State Machine

![Blackjack finite state machine](docs/Blackjack_FSM.png)

- **BETTING:** Select chips and place a wager. Clear bet returns the chips to the player's inventory
- **DEAL:** Alternate between the player and dealer until each has two cards. A frame counter controls the interval between draws
- **PLAYER:** Hit or stand. A total over 21 ends the round immediately
- **DEALER:** Reveal the second dealer card and draw until the dealer reaches 17 or the hand is full
- **RESULT:** Compare totals, determine the winner, and pay out the wager. Press the center button to go back to betting

### Cards and Hand Totals

The card generator is a counter that cycles through ranks 1 to 13 on the 100 MHz clock. Its value is sampled on the falling edge of v_sync before game logic uses it on the rising edge. Face cards count as 10. An ace counts as 1 and adds another 10 if that does not take the total over 21

Separate registers hold the player and dealer hands, with up to six cards each. This is a simplified deck model: ranks can repeat, and suits are assigned for display rather than drawn from a shuffled 52-card deck

### Betting

The player starts with six chips of each value (1, 5, 10 and 25). The number displayed under CHIPS is the number of available chips, not their combined monetary value

The wager is calculated using the number of chips of each denomination:

`bet_total = bet_1 + 5*bet_5 + 10*bet_10 + 25*bet_25`

A win returns twice the wager in each denomination, a loss forfeits the wager, and a push returns it. A rising edge on a switch adds one chip to the bet and subtracts it from inventory. The clear-bet button reverses that process

## Source Files

| File | Purpose |
| --- | --- |
| [blackjack.sv](src/blackjack.sv) | Top-level wiring, card sampling and animation control |
| [game_logic.sv](src/game/game_logic.sv) | State machine, player/dealer hands, scoring and winner |
| [card_generator.sv](src/game/card_generator.sv) | Fast repeating card-rank counter |
| [betting.sv](src/game/betting.sv) | Chips, bets and payouts |
| [graphics/](src/graphics) | Sprite rendering, dealing animation, chip stacks and text |
| [video/](src/video) | VGA synchronization and clock generation |
| [blackjack.xdc](constraints/blackjack.xdc) | Nexys A7 pin assignments and input clock |
| [assets/](assets/) | Original PNG sprite artwork and Python palette conversion script |

## Vivado Setup

1. Create a new RTL project in Vivado and select the Nexys A7-100T board (or the matching Artix-7 part)
2. Add all of the SystemVerilog files in `src/` and its subfolders as design sources. Set `blackjack` as the top-level module
3. Add `constraints/blackjack.xdc` as a constraints source. The supplied clock modules already instantiate the FPGA clocking primitive, so a second Clocking Wizard instance is not needed
4. Run synthesis, implementation and bitstream generation
5. Connect the Nexys A7 by USB and connect the VGA output to a monitor. Open Hardware Manager, connect to the board, and program the device
6. Press the down button to reset. Use the switches and buttons to play

The constraints file was prepared for this repository using the previous Pong lab constraints and the Digilent master XDC, because it was not included in the source export. The HDL files are from the final project exports; this reorganized collection has not been re-synthesized

## Graphics and Sprite Creation

### Pixel Art Design

The graphics were created using Piskel, a pixel-art editor that allows individual pixels to be drawn and edited. Separate sprites were created for the dealer, playing cards, card ranks, card suits, poker chips, card deck, and text characters

Professor Bernard Yett was used as the reference for the dealer character. His recognizable facial features, including his hair, glasses, and beard, were incorporated into the pixel-art design

Two separate 64 × 64 pixel sprites were created for the dealer:

- An idle pose used when the dealer is waiting
- A dealing pose used when the dealer distributes cards

Both sprites use similar positioning and colors so that switching between them creates an animation without significantly changing the character's position on the screen

Transparent backgrounds were used for the sprites so that they could be placed over the casino background without displaying unnecessary rectangular borders

### Original Pixel Artwork

The original PNG exports are available in [`assets/`](assets/). The previews below show the source artwork before scaling and composition in SystemVerilog.

| Idle dealer | Dealing dealer | Card face and back | Card deck | Poker chip |
| --- | --- | --- | --- | --- |
| <img src="assets/yett_idle.png" width="128" alt="Idle dealer sprite"> | <img src="assets/yett_dealing.png" width="128" alt="Dealing dealer sprite"> | <img src="assets/card_faces_sheet.png" width="96" alt="Playing card faces and back"> | <img src="assets/card_deck.png" width="64" alt="Card deck sprite"> | <img src="assets/poker_chip_16x16.png" width="64" alt="Poker chip sprite"> |

**Card ranks:**  
<img src="assets/card_ranks_sheet.png" width="468" alt="Card rank sprite sheet">

**Card suits:**  
<img src="assets/card_suits_sheet.png" width="196" alt="Card suit sprite sheet">

**Font characters:**  
<img src="assets/font_sheet.png" width="570" alt="Font sprite sheet">

### Sprite Dimensions

| Sprite | Pixel Dimensions |
|---|---|
| Yett idle pose | 64 × 64 |
| Yett dealing pose | 64 × 64 |
| Playing card face and back | 32 × 48 |
| Card ranks | 12 × 8 |
| Card suits | 13 × 14 |
| Card deck | 32 × 48 |
| Poker chip | 16 × 12 |
| Font characters | 5 × 7 |

The sprites are scaled within SystemVerilog to make them appropriately sized for the VGA display

### PNG to CSV Conversion

After creating the pixel-art sprites in Piskel, the images were exported as PNG files at their original resolutions

Since PNG files cannot be directly interpreted as graphics by the FPGA design, a Python script was used in Visual Studio Code to convert the images into numerical pixel data

The original [Python conversion script](assets/convert.py) is included in the repository. The script used the Pillow library to identify the RGBA color of each pixel and assign a corresponding palette index. A palette index of zero was reserved for transparent pixels

Two CSV files were generated for each image:

- A CSV file containing the palette index of every pixel
- A palette CSV file containing the corresponding RGB and hexadecimal color values

The original eight-bit RGB color channels were converted into four-bit RGB channels to match the VGA color outputs of the Nexys A7 board

The CSV data was then converted into SystemVerilog sprite modules using combinational logic, case statements, and coordinate comparisons

This process allowed detailed pixel-art graphics to be displayed without manually defining the color of every pixel in SystemVerilog

#### Reproducing the CSV Files

From the repository root, run:

```bash
cd assets
python -m pip install Pillow
python convert.py
```

The script reads every PNG in the current directory and writes two files per image to the generated `assets/csv/` directory: `<name>.csv` (pixel indices) and `<name>_palette.csv` (RGBA values, hexadecimal RGB, and 12-bit VGA hexadecimal colors). Palette index 0 represents transparency.

This generates 16 CSV files from the eight PNG exports. The converter produces intermediate CSV data, not complete SystemVerilog modules. The FPGA design already contains the sprite data in its existing graphics modules, so conversion is not required to build or play the game.

### Sprite Display Modules

Each sprite has its own SystemVerilog display module. The modules receive the current VGA pixel coordinates and the position of the sprite on the screen

When the current pixel falls within the boundaries of a sprite, the module determines the corresponding pixel from the sprite data and outputs its RGB color

A `visible` signal indicates whether the current pixel is part of the sprite or is transparent. This allows multiple graphics to be layered on top of the background

The same sprite module can be instantiated multiple times at different positions. This reduces the amount of duplicated artwork and allows objects such as playing cards and poker chips to be reused throughout the game

### Graphics Modules

| SystemVerilog File | Description |
|---|---|
| `yett_idle_display.sv` | Displays the dealer's idle pose |
| `yett_dealing_display.sv` | Displays the dealer's dealing pose |
| `card_display.sv` | Displays the playing card face and backing |
| `rank_display.sv` | Displays card ranks from Ace through King |
| `suit_display.sv` | Displays the four playing card suits |
| `deck_display.sv` | Displays the deck of cards |
| `chip_display.sv` | Displays an individual poker chip |
| `font_display.sv` | Displays individual letters and numbers |
| `playing_card.sv` | Combines card faces, ranks, and suits |
| `chip_stack.sv` | Controls the number of visible poker chips in a stack |
| `text_display.sv` | Combines font characters into messages and numerical displays |
| `table_draw.sv` | Draws the casino table, background, and borders |
| `deal_animation.sv` | Controls card movement during the dealing animation |
| `graphics.sv` | Combines the individual graphics modules and selects the final RGB outputs |

### Playing Card Graphics

Instead of creating 52 separate playing card sprites, the playing cards were divided into three separate graphical components: the card face, rank, and suit

The ranks and suits are displayed over the blank card face to create the corresponding playing card. This allows the same graphics modules to be reused for different card combinations

A separate card backing is used to conceal the dealer's hidden card. The graphics module selects between the card face and backing depending on the reveal signal received from the game logic

### Poker Chip Graphics

The poker chips were designed using a slightly angled side view rather than a flat, top-down view. This allows the thickness of each chip to remain visible when multiple chips are stacked together

Instead of creating a separate sprite for every possible stack size, a single poker chip sprite was created and reused multiple times

Each additional chip is positioned slightly above the previous chip, creating the appearance of a stack. The number of visible chips changes depending on the player's available balance and current bet

Different colors are used to represent the four chip denominations:

| Chip Color | Value |
|---|---:|
| Gray | 1 |
| Red | 5 |
| Green | 10 |
| Blue | 25 |

The maximum number of visible chips in each stack is limited to prevent the graphics from extending outside their designated screen area. The numerical displays show the available chip count and the total wager, regardless of the visible stack height

### Casino Table and Background

Unlike the individual sprites, the casino table and background were created directly in SystemVerilog

Coordinate comparisons were used to draw the background wall, green casino table, wooden table edge, and gold borders. This approach is similar to the object drawing techniques introduced in the previous VGA and Pong assignments

The individual sprites are layered over the background using their visibility signals. If a sprite is visible at the current pixel, its RGB values are selected instead of the background color

### Dealing Animation

The graphics design includes two dealer poses and a moving playing card to create the appearance of Professor Yett dealing cards

The animation uses position registers and frame-based timing to change the location of the moving card. This approach builds upon the movement techniques used to update the position of the ball in the Pong assignment

The graphics module provides animation status signals that allow the game logic to coordinate card distribution with the visual animation

### Text and Numerical Displays

A reusable 5 × 7 pixel font was created to display uppercase letters, numbers, and punctuation

Individual font characters are combined to display information such as:

- BLACKJACK WITH YETT
- PLACE YOUR BET
- HIT OR STAND
- PLAYER WINS
- DEALER WINS
- Player and dealer hand totals
- Available chip balance
- Current betting amount

Using reusable font characters avoids creating separate images for every possible message and numerical value

## Modifications from Previous Assignments

Our starting point was [Lab 6 Pong (SystemVerilog)](https://github.com/byett/dsd/tree/CPE487-Fall2026/SV/Labs/Lab-6), particularly the VGA timing, clock generation and frame-based object movement. The Blackjack game required a different top-level design and a new state machine

The main changes were:

- Replaced the Pong ball/bat logic with a five-state Blackjack controller, including player and dealer hands, ace handling and winner determination
- Added four betting-switch inputs, reset and clear-bet controls, and a separate module to track the player's chips and wager
- Added game-specific outputs between modules, including the hand totals, card counts, chip counts, winner code, reveal signal and display state. These drive the new VGA interface in place of the Pong scene
- Replaced object drawing with layered sprites for cards, chips and the dealer, and added a reusable font and dealing animation
- Updated the constraints for the Blackjack top-level ports. We kept VGA as the external display interface rather than adding a new display peripheral

### Retrospective FSM Example

[blackjack_fsm_example.sv](docs/examples/blackjack_fsm_example.sv) is a basic FSM example generated with ChatGPT after the completion of our project for comparison. It is not original starter code and was not used in the development or synthesis of the final game

Unlike the example, the actual `game_logic.sv` handles card values, ace totals, player and dealer card counts, dealing timers, hit and stand controls, automatic dealer decisions and winner determination. The final design also incorporates the card generator, betting logic, and VGA graphics modules. The example only demonstrates transitions between five states using external completion signals

The actual project builds on the VGA and clocking concepts from Lab 6 Pong. The example is kept outside the design sources so it will not be included in the Vivado build

## Development Process and Challenges

We first worked on the game and graphics as separate systems. The card generator and chip register files date to December 3, the game controller to December 8, and the top-level integration to December 12–14. The final source export includes the latest graphics changes and top-level wiring

### Graphics Development

The graphics development began with designing the casino scene and determining the necessary artwork. Piskel was used to create the dealer and the individual game assets

The exported PNG files were converted into palette-index CSV data and then into SystemVerilog display modules

After the individual sprites were created, supporting modules were developed to combine playing card components, display chip stacks, render text, and control dealing animations

Finally, the individual graphics modules were connected through `graphics.sv` to create the complete Blackjack display

### Sprite Alignment and Scaling

One challenge during development was determining the appropriate dimensions and positions of the sprites. The dealer, playing cards, and poker chips needed to remain proportional to one another while fitting within the 800 × 600 display area

The sprite positions and scaling factors were adjusted to maintain a consistent visual appearance

Another issue occurred during the conversion of the card rank sprite sheet. Part of the neighboring rank appeared alongside the number 9 because of incorrect sprite alignment. The rank display data was revised to correct this issue

### Behavioral Simulation

Before combining the graphics with the game logic, the graphics system was tested independently using a SystemVerilog testbench

The testbench provided example card values, hand totals, chip balances, and betting amounts to the graphics module. It then scanned the pixel coordinates of the display and recorded the corresponding RGB outputs into a PPM image file

The PPM image was converted into a PNG using Python, allowing the graphics to be visually inspected without requiring access to the FPGA board or a physical monitor

The initial behavioral simulation successfully displayed the casino background, Professor Yett, playing cards, hidden dealer card, poker chip stacks, text, and numerical values

This independent testing helped identify graphical issues before integrating the graphics with the main game logic. The original graphics testbench and editable Piskel project files were not part of the final source export. The original PNG exports and Python conversion script are now included in [assets/](assets/), and the intermediate CSV files can be regenerated using the script. The compiled sprite data is included in the display modules

### Game Integration

One challenge was coordinating the game state with what appeared on the screen. We used the player and dealer card counts to detect when a card was added, then used the frame tick to start and update the animation. The hit and stand inputs are gated by `deal_busy` so that the player cannot advance the turn during a card animation. We also changed the chip graphics to use the actual per-denomination counts rather than reconstructing chip stacks from a single total

## Team Contributions

### Game Logic — Joshua An

- Card generator and sampling, Blackjack state machine and hand scoring
- Betting, chip inventory, payout logic and board controls
- Top-level integration of the game, VGA and graphics modules

### Graphics Development — David Huang

- Pixel-art design and sprite preparation using Piskel
- Creation of the Professor Yett dealer poses
- Playing card, poker chip, card deck, and font graphics
- PNG-to-CSV palette conversion
- SystemVerilog sprite display modules
- Casino table and background design
- Dynamic poker chip stack implementation
- Playing card composition and graphical layering
- Dealing animation and text display implementation
- Graphics module integration
- Behavioral simulation and graphical output verification
- Graphics debugging and project documentation

## Sources and AI Assistance

- [CPE 487 Lab 6 — Pong](https://github.com/byett/dsd/tree/CPE487-Fall2026/SV/Labs/Lab-6): VGA sync, clocking and frame-based drawing concepts
- [Digilent Nexys A7-100T master constraints](https://github.com/Digilent/digilent-xdc/blob/master/Nexys-A7-100T-Master.xdc): board pin reference
- [OpenAI ChatGPT](https://chatgpt.com/): assisted with code examples, troubleshooting, pixel-art concepts, PNG-to-CSV conversion scripts, SystemVerilog sprite data, graphics module development/debugging, repository organization, README formatting, FSM diagram creation and adapting the constraints from the lab and board reference. We developed and modified the actual Blackjack game logic during the project. The retrospective FSM example linked above was generated after completion and is not a historical starter file. We reviewed and modified the code during development and tested the display using behavioral simulation and our board demonstration

Future improvements include adding more dealer animations, sound, and support for splitting or doubling down
