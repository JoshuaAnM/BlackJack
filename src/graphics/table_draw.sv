module table_draw (
    input logic [10:0] pixel_row, pixel_col,
    output logic [3:0] red, green, blue
);
    always_comb begin
        {red,green,blue} = 12'h212; // wall
        if (pixel_row >= 290 && pixel_row < 310)
            {red,green,blue} = 12'h742; // wood
        else if (pixel_row >= 310)
            {red,green,blue} = 12'h153; // felt
        if (pixel_col >= 12 && pixel_col < 788 &&
            ((pixel_row >= 312 && pixel_row < 315) ||
             (pixel_row >= 579 && pixel_row < 582)))
            {red,green,blue} = 12'hCA6;
        if (pixel_row >= 312 && pixel_row < 582 &&
            ((pixel_col >= 12 && pixel_col < 15) ||
             (pixel_col >= 785 && pixel_col < 788)))
            {red,green,blue} = 12'hCA6;
    end
endmodule
