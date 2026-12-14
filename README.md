# BlackJack

# Blackjack with Yett
**CPE 487 Final Project**

## Behavior Description

This project is a single-player Blackjack game implemented in SystemVerilog on the Digilent Nexys A7-100T FPGA board. The game is displayed on a monitor using VGA output, and the player interacts with the game using the switches and push buttons on the Nexys A7 board.

The objective of the game is to obtain a hand value closer to 21 than the dealer without exceeding 21. The player can place bets using virtual poker chips, hit to receive another card, or stand to end their turn.

To make the game more interactive and personalized, a pixelated version of Professor Bernard Yett was created to act as the Blackjack dealer. The dealer has two different poses, allowing the character to switch between an idle position and a dealing position throughout gameplay.

The display includes the dealer, playing cards, a card deck, poker chips, the player's chip balance, current bet, hand totals, and game status messages.

## Required Hardware and Software

- Digilent Nexys A7-100T FPGA Board
- Micro USB Cable
- VGA Cable or VGA-to-HDMI Adapter
- Monitor or TV
- AMD Vivado Design Suite
- Piskel Pixel Art Editor
- Visual Studio Code
- Python with Pillow

Piskel, Visual Studio Code, and Python were used during the graphics development process and are not required to run the game on the FPGA.

## System Architecture

The project builds upon concepts introduced throughout CPE 487, particularly the VGA graphics and object positioning techniques used in Lab 6 Pong.

The project is divided into two main components: game logic and graphics. The game logic controls the rules of Blackjack, card values, betting, hand totals, and game progression. The graphics modules receive these values and determine what is displayed on the VGA monitor.

The VGA synchronization module provides the current `pixel_row` and `pixel_col` coordinates. These coordinates are used by the graphics modules to determine which objects are visible at each pixel and assign the corresponding red, green, and blue values.

## Graphics and Sprite Creation

### Pixel Art Design

The graphics were created using Piskel, a pixel-art editor that allows individual pixels to be drawn and edited. Separate sprites were created for the dealer, playing cards, card ranks, card suits, poker chips, card deck, and text characters.

Professor Bernard Yett was used as the reference for the dealer character. His recognizable facial features, including his hair, glasses, and beard, were incorporated into the pixel-art design.

Two separate 64 × 64 pixel sprites were created for the dealer:

- An idle pose used when the dealer is waiting.
- A dealing pose used when the dealer distributes cards.

Both sprites use similar positioning and colors so that switching between them creates an animation without significantly changing the character's position on the screen.

Transparent backgrounds were used for the sprites so that they could be placed over the casino background without displaying unnecessary rectangular borders.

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

The sprites are scaled within SystemVerilog to make them appropriately sized for the VGA display.

### PNG to CSV Conversion

After creating the pixel-art sprites in Piskel, the images were exported as PNG files at their original resolutions.

Since PNG files cannot be directly interpreted as graphics by the FPGA design, a Python script was used in Visual Studio Code to convert the images into numerical pixel data.

The script used the Pillow library to identify the RGBA color of each pixel and assign a corresponding palette index. A palette index of zero was reserved for transparent pixels.

Two CSV files were generated for each image:

- A CSV file containing the palette index of every pixel.
- A palette CSV file containing the corresponding RGB and hexadecimal color values.

The original eight-bit RGB color channels were converted into four-bit RGB channels to match the VGA color outputs of the Nexys A7 board.

The CSV data was then converted into SystemVerilog sprite modules using combinational logic, case statements, and coordinate comparisons.

This process allowed detailed pixel-art graphics to be displayed without manually defining the color of every pixel in SystemVerilog.

### Sprite Display Modules

Each sprite has its own SystemVerilog display module. The modules receive the current VGA pixel coordinates and the position of the sprite on the screen.

When the current pixel falls within the boundaries of a sprite, the module determines the corresponding pixel from the sprite data and outputs its RGB color.

A `visible` signal indicates whether the current pixel is part of the sprite or is transparent. This allows multiple graphics to be layered on top of the background.

The same sprite module can be instantiated multiple times at different positions. This reduces the amount of duplicated artwork and allows objects such as playing cards and poker chips to be reused throughout the game.

### Graphics Modules

| SystemVerilog File | Description |
|---|---|
| `yett_idle_display.sv` | Displays the dealer's idle pose. |
| `yett_dealing_display.sv` | Displays the dealer's dealing pose. |
| `card_display.sv` | Displays the playing card face and backing. |
| `rank_display.sv` | Displays card ranks from Ace through King. |
| `suit_display.sv` | Displays the four playing card suits. |
| `deck_display.sv` | Displays the deck of cards. |
| `chip_display.sv` | Displays an individual poker chip. |
| `font_display.sv` | Displays individual letters and numbers. |
| `playing_card.sv` | Combines card faces, ranks, and suits. |
| `chip_stack.sv` | Controls the number of visible poker chips in a stack. |
| `text_display.sv` | Combines font characters into messages and numerical displays. |
| `table_draw.sv` | Draws the casino table, background, and borders. |
| `deal_animation.sv` | Controls card movement during the dealing animation. |
| `graphics.sv` | Combines the individual graphics modules and selects the final RGB outputs. |
| `graphics_test.sv` | Testbench used to verify the graphics through behavioral simulation. |

### Playing Card Graphics

Instead of creating 52 separate playing card sprites, the playing cards were divided into three separate graphical components: the card face, rank, and suit.

The ranks and suits are displayed over the blank card face to create the corresponding playing card. This allows the same graphics modules to be reused for different card combinations.

A separate card backing is used to conceal the dealer's hidden card. The graphics module selects between the card face and backing depending on the reveal signal received from the game logic.

### Poker Chip Graphics

The poker chips were designed using a slightly angled side view rather than a flat, top-down view. This allows the thickness of each chip to remain visible when multiple chips are stacked together.

Instead of creating a separate sprite for every possible stack size, a single poker chip sprite was created and reused multiple times.

Each additional chip is positioned slightly above the previous chip, creating the appearance of a stack. The number of visible chips changes depending on the player's available balance and current bet.

Different colors are used to represent the four chip denominations:

| Chip Color | Value |
|---|---:|
| Gray | 1 |
| Red | 5 |
| Green | 10 |
| Blue | 25 |

The maximum number of visible chips in each stack is limited to prevent the graphics from extending outside their designated screen area. The numerical balance displays the actual chip value regardless of the visible stack height.

### Casino Table and Background

Unlike the individual sprites, the casino table and background were created directly in SystemVerilog.

Coordinate comparisons were used to draw the background wall, green casino table, wooden table edge, and gold borders. This approach is similar to the object drawing techniques introduced in the previous VGA and Pong assignments.

The individual sprites are layered over the background using their visibility signals. If a sprite is visible at the current pixel, its RGB values are selected instead of the background color.

### Dealing Animation

The graphics design includes two dealer poses and a moving playing card to create the appearance of Professor Yett dealing cards.

The animation uses position registers and frame-based timing to change the location of the moving card. This approach builds upon the movement techniques used to update the position of the ball in the Pong assignment.

The graphics module provides animation status signals that allow the game logic to coordinate card distribution with the visual animation.

### Text and Numerical Displays

A reusable 5 × 7 pixel font was created to display uppercase letters, numbers, and punctuation.

Individual font characters are combined to display information such as:

- BLACKJACK WITH YETT
- PLACE YOUR BET
- HIT OR STAND
- PLAYER WINS
- DEALER WINS
- Player and dealer hand totals
- Available chip balance
- Current betting amount

Using reusable font characters avoids creating separate images for every possible message and numerical value.

## Modifications from Previous Assignments

The graphics implementation was based primarily on the VGA graphics techniques introduced in Lab 6 Pong and the earlier bouncing ball assignment.

The coordinate comparisons originally used to draw the ball and bat were expanded to determine sprite boundaries, playing card positions, and casino table regions.

The project also incorporates combinational logic, sequential logic, registers, counters, arithmetic operations, case statements, and module instantiation from earlier assignments.

Additional graphics techniques, including palette-index sprite data, reusable bitmap fonts, and graphical layering, were introduced to support the more detailed visual requirements of the Blackjack game.

## Development Process and Challenges

### Graphics Development

The graphics development began with designing the casino scene and determining the necessary artwork. Piskel was used to create the dealer and the individual game assets.

The exported PNG files were converted into palette-index CSV data and then into SystemVerilog display modules.

After the individual sprites were created, supporting modules were developed to combine playing card components, display chip stacks, render text, and control dealing animations.

Finally, the individual graphics modules were connected through `graphics.sv` to create the complete Blackjack display.

### Sprite Alignment and Scaling

One challenge during development was determining the appropriate dimensions and positions of the sprites. The dealer, playing cards, and poker chips needed to remain proportional to one another while fitting within the 800 × 600 display area.

The sprite positions and scaling factors were adjusted to maintain a consistent visual appearance.

Another issue occurred during the conversion of the card rank sprite sheet. Part of the neighboring rank appeared alongside the number 9 because of incorrect sprite alignment. The rank display data was revised to correct this issue.

### Behavioral Simulation

Before combining the graphics with the game logic, the graphics system was tested independently using a SystemVerilog testbench.

The testbench provided example card values, hand totals, chip balances, and betting amounts to the graphics module. It then scanned the pixel coordinates of the display and recorded the corresponding RGB outputs into a PPM image file.

The PPM image was converted into a PNG using Python, allowing the graphics to be visually inspected without requiring access to the FPGA board or a physical monitor.

The initial behavioral simulation successfully displayed the casino background, Professor Yett, playing cards, hidden dealer card, poker chip stacks, text, and numerical values.

This independent testing helped identify graphical issues before integrating the graphics with the main game logic.

## Team Contributions

### Graphics Development — David

- Pixel-art design and sprite preparation using Piskel.
- Creation of the Professor Yett dealer poses.
- Playing card, poker chip, card deck, and font graphics.
- PNG-to-CSV palette conversion.
- SystemVerilog sprite display modules.
- Casino table and background design.
- Dynamic poker chip stack implementation.
- Playing card composition and graphical layering.
- Dealing animation and text display implementation.
- Graphics module integration.
- Behavioral simulation and graphical output verification.
- Graphics debugging and project documentation.

## AI Assistance

ChatGPT was used to assist with the creation of pixel-art concepts, PNG-to-CSV conversion scripts, generation of SystemVerilog sprite data, development of graphics modules, and troubleshooting during Vivado simulation.

The generated code was reviewed and incorporated into the project using concepts from previous CPE 487 assignments. Behavioral simulation was performed to verify the initial graphics output and identify issues with sprite positioning and alignment.
