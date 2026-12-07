#!/usr/bin/env python3
"""Cat sprite hero thanh bo phan cho Skeleton2D cutout rig.

- Cat nen (flood-fill tu bien) tu sprites/source/hero.png
- Cat 6 bo phan; chi (tay/chan/duoi) giu pixel, torso bi lac cac vung do
  (chan khong bi "bong ma" khi xoay xuong, dung yen thi khong thay gi)
- Giam size x0.25, luu vao sprites/parts/
- Ve preview rest/walk/attack vao _preview/ de kiem bang mat
"""
import os
from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = os.path.join(ROOT, "game", "sprites")
PREVIEW = os.path.join(ROOT, "_preview")

# name: (x0, y0, x1, y1, pivot_x, pivot_y) — toa do trong anh goc 1024
PARTS = {
    "head":      (227, 133, 565, 470, 380, 447),
    "torso":     (235, 415, 545, 745, 387, 727),
    "arm_back":  (235, 430, 345, 685, 283, 460),
    "arm_sword": (470, 425, 780, 705, 469, 467),
    "leg_l":     (233, 720, 365, 945, 287, 742),
    "leg_r":     (350, 720, 550, 945, 440, 742),
}
# pixel ben trai moc nay trong crop arm_sword thuoc ve torso (canh tay xay sang phai)
ARM_SWORD_OWN_X = 535
HIPS = (387, 727)  # diem goc cua rig (xuong hong) trong toa do goc
DRAW_ORDER = ["leg_l", "leg_r", "arm_back", "torso", "head", "arm_sword"]
# (bi_lac, giu_pixel): xoa pixel o phan bi_lac tai vung chong lan ma phan kia co mau
ERASE = [
    ("torso", "head"), ("torso", "arm_back"), ("torso", "arm_sword"),
    ("torso", "leg_l"), ("torso", "leg_r"),
    ("arm_back", "head"), ("leg_l", "leg_r"),
]
SCALE = 0.25


def key_background(img):
    src = img.convert("RGB")
    w, h = src.size
    marker = (0, 255, 1)
    for s in [(0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1),
              (w // 2, 0), (w // 2, h - 1), (0, h // 2), (w - 1, h // 2)]:
        ImageDraw.floodfill(src, s, marker, thresh=30)
    rgba = src.convert("RGBA")
    px = rgba.load()
    for y in range(h):
        for x in range(w):
            if px[x, y][:3] == marker:
                px[x, y] = (0, 0, 0, 0)
    return rgba


def cut_parts(full):
    parts = {}
    for name, (x0, y0, x1, y1, px, py) in PARTS.items():
        parts[name] = {
            "img": full.crop((x0, y0, x1, y1)).copy(),
            "pivot": (px - x0, py - y0),
            "origin": (x0, y0),
        }
    return parts


def erase_overlaps(parts):
    # arm_sword chi giu phan ben phai moc ARM_SWORD_OWN_X
    arm = parts["arm_sword"]
    apx = arm["img"].load()
    cut = ARM_SWORD_OWN_X - arm["origin"][0]
    for y in range(arm["img"].height):
        for x in range(min(cut, arm["img"].width)):
            apx[x, y] = (0, 0, 0, 0)
    for target, owner in ERASE:
        lo, up = parts[target], parts[owner]
        lox0, loy0 = lo["origin"]
        upx0, upy0 = up["origin"]
        ox0, oy0 = max(lox0, upx0), max(loy0, upy0)
        ox1 = min(lox0 + lo["img"].width, upx0 + up["img"].width)
        oy1 = min(loy0 + lo["img"].height, upy0 + up["img"].height)
        if ox0 >= ox1 or oy0 >= oy1:
            continue
        lo_px, up_px = lo["img"].load(), up["img"].load()
        for y in range(oy0, oy1):
            for x in range(ox0, ox1):
                if up_px[x - upx0, y - upy0][3] > 0:
                    lo_px[x - lox0, y - loy0] = (0, 0, 0, 0)


def downscale(parts):
    for d in parts.values():
        w, h = d["img"].size
        d["img"] = d["img"].resize((int(w * SCALE), int(h * SCALE)), Image.BOX)
        px = d["img"].load()
        for y in range(d["img"].height):
            for x in range(d["img"].width):
                r, g, b, a = px[x, y]
                if a < 100 or (r > 170 and g < 110 and 40 < b < 170):
                    px[x, y] = (0, 0, 0, 0)
                elif a < 255:
                    px[x, y] = (r, g, b, 255)
        d["pivot"] = (d["pivot"][0] * SCALE, d["pivot"][1] * SCALE)


def composite(parts, angles, bob=0.0, zoom=2.0, canvas=(420, 520)):
    """angles: do goc theo GODOT (thuan chieu dong ho > 0)."""
    W, H = int(canvas[0] * zoom), int(canvas[1] * zoom)
    out = Image.new("RGBA", (W, H), (35, 40, 55, 255))
    origin = (W // 2, int(H * 0.78) + bob * zoom)
    for name in DRAW_ORDER:
        d = parts[name]
        big = d["img"].resize((int(d["img"].width * zoom), int(d["img"].height * zoom)), Image.NEAREST)
        ox = origin[0] + (d["origin"][0] - HIPS[0]) * SCALE * zoom
        oy = origin[1] + (d["origin"][1] - HIPS[1]) * SCALE * zoom
        piv = (ox + d["pivot"][0] * zoom, oy + d["pivot"][1] * zoom)
        layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
        layer.alpha_composite(big, (int(ox), int(oy)))
        angle = angles.get(name, 0.0)
        if abs(angle) > 0.01:
            layer = layer.rotate(-angle, center=piv, resample=Image.BILINEAR)
        out.alpha_composite(layer)
    return out


def main():
    os.makedirs(PREVIEW, exist_ok=True)
    full = key_background(Image.open(os.path.join(BASE, "source", "hero.png")))
    parts = cut_parts(full)
    erase_overlaps(parts)
    downscale(parts)
    out_dir = os.path.join(BASE, "parts")
    os.makedirs(out_dir, exist_ok=True)
    for name, d in parts.items():
        d["img"].save(os.path.join(out_dir, f"{name}.png"), optimize=True)
        print(name, d["img"].size, "pivot", tuple(round(p, 2) for p in d["pivot"]))

    frames = {
        "rest": composite(parts, {}),
        "walk": composite(parts, {"leg_l": 18, "leg_r": -18, "arm_back": -12, "arm_sword": 12, "torso": 3}, bob=-3),
        "attack": composite(parts, {"arm_sword": 45, "arm_back": -10, "torso": 5, "head": -4}),
    }
    w, h = frames["rest"].size
    sheet = Image.new("RGBA", (w * 3, h), (25, 28, 40, 255))
    for i, name in enumerate(["rest", "walk", "attack"]):
        sheet.paste(frames[name], (i * w, 0))
    sheet.save(os.path.join(PREVIEW, "poses.png"))
    for name, frame in frames.items():
        zoom = frame.resize((frame.width * 2, frame.height * 2), Image.NEAREST)
        zoom.save(os.path.join(PREVIEW, f"pose_{name}.png"))
    print("preview saved:", PREVIEW)


if __name__ == "__main__":
    main()
