
from PIL import Image
import csv
import os

input_folder = "."
output_folder = "csv"

os.makedirs(output_folder, exist_ok=True)

for filename in os.listdir(input_folder):

    if not filename.lower().endswith(".png"):
        continue

    # Open the PNG image
    img = Image.open(
        os.path.join(input_folder, filename)
    ).convert("RGBA")

    width, height = img.size

    # Index 0 represents transparency
    palette = [(0, 0, 0, 0)]
    pixel_data = []

    # Convert each pixel into a palette index
    for y in range(height):

        row = []

        for x in range(width):

            color = img.getpixel((x, y))

            if color[3] == 0:
                index = 0

            else:
                if color not in palette:
                    palette.append(color)

                index = palette.index(color)

            row.append(index)

        pixel_data.append(row)

    name = os.path.splitext(filename)[0]

    # Save pixel indices into a CSV file
    with open(
        os.path.join(output_folder, name + ".csv"),
        "w", newline=""
    ) as file:

        writer = csv.writer(file)
        writer.writerows(pixel_data)

    # Save the color palette
    with open(
        os.path.join(output_folder, name + "_palette.csv"),
        "w", newline=""
    ) as file:

        writer = csv.writer(file)

        writer.writerow([
            "Index", "Red", "Green", "Blue",
            "Alpha", "HEX", "VGA_HEX"
        ])

        for index, color in enumerate(palette):

            r, g, b, a = color

            hex_color = f"#{r:02X}{g:02X}{b:02X}"
            vga_hex = f"{r >> 4:X}{g >> 4:X}{b >> 4:X}"

            writer.writerow([
                index, r, g, b, a,
                hex_color, vga_hex
            ])

    print(f"Converted: {filename}")
    print(f"Size: {width} x {height}")
    print(f"Palette entries: {len(palette)}")

    if len(palette) > 16:
        print("WARNING: More than 16 palette entries")

    print()

print("Conversion complete!")
