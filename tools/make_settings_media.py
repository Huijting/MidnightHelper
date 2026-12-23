"""Draws the small white pictures of the settings window (Modules/SettingsWindow.lua) -> Media/Settings/*.tga.

Our own shapes, white with alpha, coloured in the game with SetVertexColor. Drawn 8x too big and scaled down for smooth
edges. Run: probe_job.txt = `run make_settings_media`. Prints every file it wrote, read back from disk.
"""
import os

from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), "Media", "Settings")
S = 8


def save(name, w, h, draw):
    big = Image.new("L", (w * S, h * S), 0)
    draw(ImageDraw.Draw(big))
    alpha = big.resize((w, h), Image.LANCZOS)
    im = Image.new("RGBA", (w, h), (255, 255, 255, 0))
    im.putalpha(alpha)
    path = os.path.join(OUT, name)
    im.save(path + ".tmp", format="TGA")
    os.replace(path + ".tmp", path)
    back = Image.open(path)
    lo, hi = back.getchannel("A").getextrema()
    print("%-18s %s %s alpha %d-%d" % (name, back.size, back.mode, lo, hi))


def corner(line):
    # The top left corner of a round box: the quarter of a circle whose middle is the bottom right of the picture.
    def draw(d):
        r = 32 * S
        d.ellipse((0, 0, 2 * r, 2 * r), fill=255)
        if line:
            t = int(3.2 * S)  # one unit at a corner of 10
            d.ellipse((t, t, 2 * r - t, 2 * r - t), fill=0)
    return draw


def switch(line):
    def draw(d):
        w, h = 64 * S, 32 * S
        d.rounded_rectangle((0, 0, w - 1, h - 1), radius=h // 2, fill=255)
        if line:
            t = int(1.9 * S)
            d.rounded_rectangle((t, t, w - 1 - t, h - 1 - t), radius=h // 2 - t, fill=0)
    return draw


def back(d):
    # An arrow that turns back: a point to the left, and a bow under it.
    u = 2 * S
    w = int(1.9 * u)
    d.line((3 * u, 6 * u, 9.5 * u, 6 * u), fill=255, width=w)
    d.arc((6 * u - w / 2, 6 * u - w / 2, 13 * u + w / 2, 13 * u + w / 2), -90, 90, fill=255, width=w)
    d.line((9.5 * u, 13 * u, 6 * u, 13 * u), fill=255, width=w)
    d.line((6 * u, 2.6 * u, 2.6 * u, 6 * u, 6 * u, 9.4 * u), fill=255, width=w, joint="curve")
    for x, y in ((6, 2.6), (6, 9.4), (6, 13), (2.6, 6)):
        d.ellipse((x * u - w / 2, y * u - w / 2, x * u + w / 2, y * u + w / 2), fill=255)


os.makedirs(OUT, exist_ok=True)
save("corner_fill.tga", 32, 32, corner(False))
save("corner_line.tga", 32, 32, corner(True))
save("switch_fill.tga", 64, 32, switch(False))
save("switch_line.tga", 64, 32, switch(True))
save("disc.tga", 32, 32, lambda d: d.ellipse((0, 0, 32 * S - 1, 32 * S - 1), fill=255))
save("back.tga", 32, 32, back)
save("down.tga", 16, 16, lambda d: d.polygon((1 * S, 4 * S, 15 * S, 4 * S, 8 * S, 12 * S), fill=255))
