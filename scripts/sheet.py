#!/usr/bin/env python3
# Contact sheet of screenshots: sheet.py out.png a.png b.png ... (4 per row, half size, labelled).
import sys
from PIL import Image, ImageDraw
out, files = sys.argv[1], sys.argv[2:]
w, h, cols = 240, 427, 4
rows = (len(files) + cols - 1) // cols
sheet = Image.new("RGB", (cols * w, rows * (h + 16)), "gray")
d = ImageDraw.Draw(sheet)
for i, f in enumerate(files):
    x, y = (i % cols) * w, (i // cols) * (h + 16)
    sheet.paste(Image.open(f).convert("RGB").resize((w, h)), (x, y + 16))
    d.text((x + 4, y + 2), f.split("/")[-1][:-4], fill="white")
sheet.save(out)
