"""Builds captioned store screenshots (iPhone, iPad, Android phone, Android
tablet), the Play feature graphic and store icons from the raw captures in
store/raw/ (made by tool/capture_store_shots.sh).
Run from the project root:  python3 tool/make_store_art.py
"""
import os

from PIL import Image, ImageDraw, ImageFilter, ImageFont

SF = "/System/Library/Fonts/SFNS.ttf"
NAVY_TOP, NAVY_BOTTOM = (27, 59, 107), (8, 20, 40)
TEAL = (45, 212, 191)

# (raw file, title, subtitle) in store order.
SHOTS = [
    ("01_home", "Hear what's around you", "One big button starts live detection"),
    ("02_assistant", "Just ask", "\u201cWhat is in front of me?\u201d"),
    ("03_settings", "Your language", "English, Urdu, Hindi and Spanish"),
    ("04_urdu", "Urdu, right to left", "Screens and voice in Urdu"),
    ("05_obstacles", "Obstacles first", "With their direction: left, ahead or right"),
    ("06_help", "Honest about limits", "Never says a path is clear"),
]

# name, size, source set, status-bar crop (px of raw), output dir
TARGETS = [
    ("iphone_6.9", (1320, 2868), "iphone", 0, "store/ios/screenshots/iphone_6.9"),
    ("ipad_13", (2064, 2752), "ipad", 0, "store/ios/screenshots/ipad_13"),
    ("android_phone", (1080, 1920), "iphone", 170, "store/android/screenshots/phone"),
    ("android_tablet", (1600, 2560), "ipad", 72, "store/android/screenshots/tablet_10"),
]


def font(size, weight):
    f = ImageFont.truetype(SF, size)
    f.set_variation_by_name(weight)
    return f


def gradient(size, top, bottom):
    w, h = size
    g = Image.new("RGB", (1, h))
    for y in range(h):
        t = y / max(1, h - 1)
        g.putpixel((0, y), tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3)))
    return g.resize(size)


def glow(img, center, radius, color, alpha):
    layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
    cx, cy = center
    ImageDraw.Draw(layer).ellipse([cx - radius, cy - radius, cx + radius, cy + radius], fill=color + (alpha,))
    return Image.alpha_composite(img, layer.filter(ImageFilter.GaussianBlur(radius / 2)))


def fit(text, max_w, start, weight):
    size = start
    while size > 10 and font(size, weight).getlength(text) > max_w:
        size -= 2
    return font(size, weight)


def rounded(img, radius):
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, img.size[0] - 1, img.size[1] - 1], radius, fill=255)
    out = img.convert("RGBA")
    out.putalpha(mask)
    return out


def compose(raw, size, title, subtitle):
    W, H = size
    bg = gradient(size, NAVY_TOP, NAVY_BOTTOM).convert("RGBA")
    bg = glow(bg, (W // 2, int(H * 0.9)), int(W * 0.6), TEAL, 45)
    bg = glow(bg, (int(W * 0.85), int(H * 0.05)), int(W * 0.3), TEAL, 35)
    d = ImageDraw.Draw(bg)

    tf = fit(title, W * 0.88, int(W * 0.08), "Heavy")
    sf = fit(subtitle, W * 0.86, int(W * 0.042), "Medium")
    ty = int(H * 0.05)
    d.text(((W - tf.getlength(title)) / 2, ty), title, font=tf, fill=(255, 255, 255))
    sy = ty + tf.getbbox(title)[3] + int(H * 0.014)
    d.text(((W - sf.getlength(subtitle)) / 2, sy), subtitle, font=sf, fill=TEAL)
    top = sy + sf.getbbox(subtitle)[3] + int(H * 0.035)

    avail_h, avail_w = H - top - int(H * 0.035), W * 0.84
    scale = min(avail_w / raw.width, avail_h / raw.height)
    shot = raw.resize((int(raw.width * scale), int(raw.height * scale)), Image.LANCZOS)
    radius = int(shot.width * 0.07)
    x = (W - shot.width) // 2
    shadow = Image.new("RGBA", size, (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        [x, top + int(H * 0.01), x + shot.width, top + shot.height + int(H * 0.01)], radius, fill=(0, 0, 0, 150))
    bg = Image.alpha_composite(bg, shadow.filter(ImageFilter.GaussianBlur(W * 0.025)))
    bg.alpha_composite(rounded(shot, radius), (x, top))
    ImageDraw.Draw(bg).rounded_rectangle(
        [x, top, x + shot.width - 1, top + shot.height - 1], radius, outline=(255, 255, 255, 60), width=max(2, W // 500))
    return bg.convert("RGB")


def feature_graphic(icon):
    W, H = 1024, 500
    bg = gradient((W, H), NAVY_TOP, NAVY_BOTTOM).convert("RGBA")
    bg = glow(bg, (230, 250), 230, TEAL, 60)
    bg.alpha_composite(rounded(icon.resize((300, 300), Image.LANCZOS), 66), (80, 100))
    d = ImageDraw.Draw(bg)
    d.text((430, 120), "AI Vision Assistant", font=fit("AI Vision Assistant", 560, 60, "Heavy"), fill=(255, 255, 255))
    d.text((432, 205), "Hear what's around you", font=font(36, "Semibold"), fill=TEAL)
    small = font(26, "Medium")
    d.text((432, 285), "Offline object detection with direction", font=small, fill=(205, 220, 240))
    d.text((432, 325), "English · Urdu · Hindi · Spanish", font=small, fill=(205, 220, 240))
    d.text((432, 365), "No ads · No tracking", font=small, fill=(205, 220, 240))
    bg.convert("RGB").save("store/android/feature_graphic_1024x500.png")


def main():
    for name, size, src, crop_top, out in TARGETS:
        os.makedirs(out, exist_ok=True)
        for i, (file, title, sub) in enumerate(SHOTS, 1):
            raw = Image.open(f"store/raw/{src}/{file}.png").convert("RGB")
            if crop_top:  # Android shots: drop the iOS status bar
                raw = raw.crop((0, crop_top, raw.width, raw.height))
            compose(raw, size, title, sub).save(f"{out}/{i:02d}.png")
        print(name, size, "->", out)
    icon = Image.open("assets/branding/app_icon.png").convert("RGBA")
    os.makedirs("store/ios", exist_ok=True)
    icon.convert("RGB").save("store/ios/app_store_icon_1024.png")
    icon.resize((512, 512), Image.LANCZOS).convert("RGB").save("store/android/icon_512.png")
    feature_graphic(icon)
    print("icons + feature graphic done")


if __name__ == "__main__":
    main()
