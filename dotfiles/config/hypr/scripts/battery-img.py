#!/usr/bin/env python3
import os
from PIL import Image, ImageDraw, ImageFont

try:
    cap = int(open("/sys/class/power_supply/BAT0/capacity").read().strip())
except Exception:
    cap = 0

try:
    plugged = open("/sys/class/power_supply/ADP1/online").read().strip() == "1"
except Exception:
    plugged = False

if plugged:
    bg_color = (52, 199, 89, 255)      # iOS Green #34c759
    fg_color = (255, 255, 255, 255)    # White
    label = "\uf0e7"
elif cap <= 10:
    bg_color = (255, 59, 48, 255)      # Red #ff3b30
    fg_color = (255, 255, 255, 255)    # White
    label = str(cap)
elif cap <= 20:
    bg_color = (255, 149, 0, 255)      # Orange #ff9500
    fg_color = (26, 15, 0, 255)        # Dark
    label = str(cap)
else:
    bg_color = (255, 255, 255, 255)    # White #ffffff
    fg_color = (17, 24, 30, 255)       # Dark Slate
    label = str(cap)

scale = 4
S = 56 * scale
pill_w, pill_h = 46 * scale, 26 * scale
nub_w, nub_h = 3 * scale, 8 * scale
gap = 2 * scale

img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
draw = ImageDraw.Draw(img)

pill_x = 2 * scale
pill_y = (S - pill_h) // 2

# 1. Main battery pill body
draw.rounded_rectangle([pill_x, pill_y, pill_x + pill_w, pill_y + pill_h], radius=8 * scale, fill=bg_color)

# 2. Smooth D-shaped terminal nub (flat left edge, full curved right edge matching Waybar)
nub_x = pill_x + pill_w + gap
nub_cy = S // 2
draw.pieslice(
    [nub_x - nub_w, nub_cy - (nub_h // 2), nub_x + nub_w, nub_cy + (nub_h // 2)],
    start=-90,
    end=90,
    fill=bg_color,
)

# 3. Centered Nerd Font text / lightning icon
font = None
for fp in [
    "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-ExtraBold.ttf",
    "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Bold.ttf",
    "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Regular.ttf",
]:
    if os.path.exists(fp):
        font = ImageFont.truetype(fp, 12 * scale)
        break
if font is None:
    font = ImageFont.load_default()

bbox = draw.textbbox((0, 0), label, font=font)
tw, th = bbox[2] - bbox[0], bbox[3] - bbox[1]
tx = pill_x + (pill_w - tw) / 2 - bbox[0]
ty = pill_y + (pill_h - th) / 2 - bbox[1]
draw.text((tx, ty), label, font=font, fill=fg_color)

img = img.resize((56, 56), Image.Resampling.LANCZOS)
img.save("/tmp/hyprlock-battery.png")
print("/tmp/hyprlock-battery.png")
