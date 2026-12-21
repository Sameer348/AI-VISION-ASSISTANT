"""Renders the AI Vision Assistant app icon and its Android adaptive foreground.

Mark: a camera lens whose light turns into sound waves ("sight, spoken").
Geometry mirrors lib/shared/widgets/brand_mark.dart so icon and in-app mark match.
Run: python3 tool/make_icon.py  (needs Pillow)
"""
import math

from PIL import Image, ImageDraw

S = 1024
K = 4  # supersample factor for anti-aliasing
N = S * K
TOP, BOTTOM = (0x1B, 0x3B, 0x6B), (0x0B, 0x1F, 0x3A)
TEAL, WHITE = (0x2D, 0xD4, 0xBF), (255, 255, 255)

# Shared geometry (fractions of the tile), keep in sync with brand_mark.dart.
CX, CY = 0.38, 0.50
LENS_R, LENS_W = 0.15, 0.06  # stroke centre-line radius, stroke width
CORE_R = 0.07
WAVES = ((0.28, 0.055, TEAL), (0.38, 0.055, WHITE))  # centre-line radius, stroke, colour
SWEEP = 40  # degrees either side of horizontal


def render(path, background, scale):
    img = Image.new("RGBA", (N, N), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    if background:  # full-bleed vertical gradient; stores apply their own corner mask
        for y in range(N):
            t = y / N
            d.line([(0, y), (N, y)], fill=tuple(int(a + (b - a) * t) for a, b in zip(TOP, BOTTOM)))

    px = lambda v: v * scale * N  # a length
    ox, oy = (0.5 + (CX - 0.5) * scale) * N, (0.5 + (CY - 0.5) * scale) * N  # lens centre

    def dot(x, y, r, color):
        d.ellipse([x - r, y - r, x + r, y + r], fill=color)

    def stroke(r, w, color, start, end):
        # Stamp round dots along the centre-line: exact width and round caps.
        steps = 720
        for i in range(steps + 1):
            a = math.radians(start + (end - start) * i / steps)
            dot(ox + px(r) * math.cos(a), oy + px(r) * math.sin(a), px(w) / 2, color)

    if background:
        # Soft teal glow behind the lens and a gentle top sheen give the flat tile depth.
        from PIL import ImageFilter
        glow = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        gd = ImageDraw.Draw(glow)
        r = px(0.36)
        gd.ellipse([ox - r, oy - r, ox + r, oy + r], fill=TEAL + (70,))
        img.alpha_composite(glow.filter(ImageFilter.GaussianBlur(px(0.12))))
        sheen = Image.new("RGBA", (N, N), (0, 0, 0, 0))
        ImageDraw.Draw(sheen).ellipse([-0.3 * N, -0.75 * N, 1.3 * N, 0.42 * N], fill=(255, 255, 255, 18))
        img.alpha_composite(sheen.filter(ImageFilter.GaussianBlur(N * 0.12)))
        d = ImageDraw.Draw(img)

    stroke(LENS_R, LENS_W, WHITE, 0, 360)
    dot(ox, oy, px(CORE_R), TEAL)
    dot(ox + px(0.028), oy - px(0.028), px(0.02), WHITE)  # glint
    for r, w, color in WAVES:
        stroke(r, w, color, -SWEEP, SWEEP)

    out = img.resize((S, S), Image.LANCZOS)
    (out.convert("RGB") if background else out).save(path)


def main():
    render("assets/branding/app_icon.png", background=True, scale=1.0)
    # Android adaptive icon: transparent, inside the 66% safe zone.
    render("assets/branding/app_icon_foreground.png", background=False, scale=0.62)


if __name__ == "__main__":
    main()
