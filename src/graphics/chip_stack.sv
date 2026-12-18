// A stack of up to six visible chips. Actual balance is displayed separately.
module chip_stack (
    input logic [10:0] pixel_row, pixel_col, icon_x, base_y,
    input logic [15:0] count,
    input logic [1:0] denomination, // 0=1, 1=5, 2=10, 3=25
    output logic [3:0] red, green, blue,
    output logic visible
);
    logic [11:0] rgb;
    logic [11:0] c0;
    logic on0;
    logic [10:0] y0;
    assign y0 = base_y - 11'd0;
    chip_display chip0 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y0), .enable(count > 0 && base_y >= 0),
        .red(c0[11:8]), .green(c0[7:4]), .blue(c0[3:0]), .visible(on0));
    logic [11:0] c1;
    logic on1;
    logic [10:0] y1;
    assign y1 = base_y - 11'd6;
    chip_display chip1 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y1), .enable(count > 1 && base_y >= 6),
        .red(c1[11:8]), .green(c1[7:4]), .blue(c1[3:0]), .visible(on1));
    logic [11:0] c2;
    logic on2;
    logic [10:0] y2;
    assign y2 = base_y - 11'd12;
    chip_display chip2 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y2), .enable(count > 2 && base_y >= 12),
        .red(c2[11:8]), .green(c2[7:4]), .blue(c2[3:0]), .visible(on2));
    logic [11:0] c3;
    logic on3;
    logic [10:0] y3;
    assign y3 = base_y - 11'd18;
    chip_display chip3 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y3), .enable(count > 3 && base_y >= 18),
        .red(c3[11:8]), .green(c3[7:4]), .blue(c3[3:0]), .visible(on3));
    logic [11:0] c4;
    logic on4;
    logic [10:0] y4;
    assign y4 = base_y - 11'd24;
    chip_display chip4 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y4), .enable(count > 4 && base_y >= 24),
        .red(c4[11:8]), .green(c4[7:4]), .blue(c4[3:0]), .visible(on4));
    logic [11:0] c5;
    logic on5;
    logic [10:0] y5;
    assign y5 = base_y - 11'd30;
    chip_display chip5 (.pixel_row(pixel_row), .pixel_col(pixel_col),
        .icon_x(icon_x), .icon_y(y5), .enable(count > 5 && base_y >= 30),
        .red(c5[11:8]), .green(c5[7:4]), .blue(c5[3:0]), .visible(on5));
    always_comb begin
        rgb = 0; visible = 0;
        if (on0) begin rgb = c0; visible = 1; end
        if (on1) begin rgb = c1; visible = 1; end
        if (on2) begin rgb = c2; visible = 1; end
        if (on3) begin rgb = c3; visible = 1; end
        if (on4) begin rgb = c4; visible = 1; end
        if (on5) begin rgb = c5; visible = 1; end
        // Recolor only the two red shades; keep white and outlines.
        case (denomination)
            0: begin
                if (rgb == 12'hB23) rgb = 12'hAAA;
                else if (rgb == 12'h823) rgb = 12'h666;
            end
            2: begin
                if (rgb == 12'hB23) rgb = 12'h383;
                else if (rgb == 12'h823) rgb = 12'h252;
            end
            3: begin
                if (rgb == 12'hB23) rgb = 12'h46A;
                else if (rgb == 12'h823) rgb = 12'h235;
            end
            default: begin end
        endcase
        {red,green,blue} = rgb;
    end
endmodule
