#!/usr/bin/env python3
"""Tach bo phan tu sheet sprite (mo hinh "bo phan thao roi") cho Skeleton2D rig.

- Nhap: sprites/source/hero_parts_sheet.png, enemy_parts_sheet.png (luoi 3x2)
- Cat nen (flood-fill tu bien), tach theo o luoi, trim ve bbox tung manh
- Pivot tung manh dat theo ty le bbox (sua trong PIVOTS)
- Giam size x0.25 -> sprites/parts/ (hero), sprites/parts_enemy/ (quai)
- Ve preview lap rap rest/walk/attack/... de kiem bang mat
"""
import json
import os
from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = os.path.join(ROOT, "game", "sprites")
PREVIEW = os.path.join(ROOT, "_preview")
SCALE = 0.25

# name -> (dong, cot) tren luoi 3x2; pivot -> ty le trong bbox sau trim
SHEETS = {
    "hero": {
        "file": "hero_parts_sheet.png",
        "out": "parts",
        "grid": (2, 3),
        "parts": {
            "head": (0, 0), "torso": (0, 1), "arm_back": (0, 2),
            "arm_sword": (1, 0), "leg_l": (1, 1), "leg_r": (1, 2),
        },
        "pivots": {
            "head": (0.5, 1.0), "torso": (0.5, 1.0), "arm_back": (0.5, 0.06),
            "arm_sword": (0.28, 0.12), "leg_l": (0.5, 0.05), "leg_r": (0.5, 0.05),
        },
    },
    "enemy": {
        "file": "enemy_parts_sheet.png",
        "out": "parts_enemy",
        "grid": (2, 3),
        "parts": {
            "body": (0, 0), "arm_l": (0, 1), "arm_r": (0, 2),
            "leg_l": (1, 0), "leg_r": (1, 1), "tail": (1, 2),
        },
        "pivots": {
            "body": (0.5, 0.95), "arm_l": (0.97, 0.45), "arm_r": (0.03, 0.45),
            "leg_l": (0.5, 0.05), "leg_r": (0.5, 0.05), "tail": (0.08, 0.65),
        },
    },
}


def key_background(img):
    src = img.convert("RGB")
    w, h = src.size
    bg = src.getpixel((2, 2))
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
    return rgba, bg


def clean_alpha(img, bg):
    px = img.load()
    for y in range(img.height):
        for x in range(img.width):
            r, g, b, a = px[x, y]
            far = ((r - bg[0]) ** 2 + (g - bg[1]) ** 2 + (b - bg[2]) ** 2) > 50 * 50
            if a < 100 or (a < 255 and not far):
                px[x, y] = (0, 0, 0, 0)
            elif a < 255:
                px[x, y] = (r, g, b, 255)
    return img


def drop_small_blobs(img, min_area):
    """Xoa cum pixel rieng le: nho hon min_area HOAC nam xa khoi chinh."""
    w, h = img.size
    px = img.load()
    seen = [[False] * w for _ in range(h)]
    blobs = []
    for sy in range(h):
        for sx in range(w):
            if px[sx, sy][3] > 0 and not seen[sy][sx]:
                stack = [(sx, sy)]
                seen[sy][sx] = True
                cells = []
                while stack:
                    x, y = stack.pop()
                    cells.append((x, y))
                    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                        nx, ny = x + dx, y + dy
                        if 0 <= nx < w and 0 <= ny < h and not seen[ny][nx] and px[nx, ny][3] > 0:
                            seen[ny][nx] = True
                            stack.append((nx, ny))
                blobs.append(cells)
    if len(blobs) <= 1:
        return img
    main_blob = max(blobs, key=len)
    xs = [c[0] for c in main_blob]
    ys = [c[1] for c in main_blob]
    mbox = (min(xs) - 12, min(ys) - 12, max(xs) + 12, max(ys) + 12)
    for cells in blobs:
        if cells is main_blob:
            continue
        bx = [c[0] for c in cells]
        by = [c[1] for c in cells]
        touches = not (max(bx) < mbox[0] or min(bx) > mbox[2] or max(by) < mbox[1] or min(by) > mbox[3])
        if len(cells) < min_area or not touches:
            for x, y in cells:
                px[x, y] = (0, 0, 0, 0)
    return img


def extract(sheet_name):
    cfg = SHEETS[sheet_name]
    full, bg = key_background(Image.open(os.path.join(BASE, "source", cfg["file"])))
    w, h = full.size
    rows, cols = cfg["grid"]
    cw, ch = w // cols, h // rows
    out_dir = os.path.join(BASE, cfg["out"])
    os.makedirs(out_dir, exist_ok=True)
    parts = {}
    for name, (row, col) in cfg["parts"].items():
        cell = full.crop((col * cw, row * ch, (col + 1) * cw, (row + 1) * ch))
        bbox = cell.getbbox()
        part = cell.crop(bbox)
        part = part.resize((int(part.width * SCALE), int(part.height * SCALE)), Image.BOX)
        clean_alpha(part, bg)
        drop_small_blobs(part, 40)
        part = part.crop(part.getbbox())
        part.save(os.path.join(out_dir, f"{name}.png"), optimize=True)
        pfx, pfy = cfg["pivots"][name]
        pivot = (part.width * pfx, part.height * pfy)
        parts[name] = {"size": part.size, "pivot": pivot}
        print(f"{sheet_name}/{name}: {part.size} pivot=({pivot[0]:.1f},{pivot[1]:.1f})")
    return parts


def composite(parts, order, angles, origin, zoom=2.0, scale=1.0):
    canvas = Image.new("RGBA", (520, 520), (35, 40, 55, 255))
    for name in order:
        d = parts[name]
        img = Image.open(os.path.join(d["path"]))
        ps = d.get("pscale", 1.0)
        big = img.resize((int(img.width * zoom * scale * ps), int(img.height * zoom * scale * ps)), Image.NEAREST)
        piv = (d["pivot"][0] * zoom * scale * ps, d["pivot"][1] * zoom * scale * ps)
        pos = d["pos"]
        ox = origin[0] + pos[0] * zoom * scale - piv[0]
        oy = origin[1] + pos[1] * zoom * scale - piv[1]
        layer = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
        layer.alpha_composite(big, (int(ox), int(oy)))
        angle = angles.get(name, 0.0)
        if abs(angle) > 0.01:
            layer = layer.rotate(-angle, center=(ox + piv[0], oy + piv[1]), resample=Image.BILINEAR)
        canvas.alpha_composite(layer)
    return canvas


def main():
    os.makedirs(PREVIEW, exist_ok=True)
    hero = extract("hero")
    enemy = extract("enemy")

    # lap rap thu nghiem: pos = vi tri pivot so voi hips/goc rig (don vi part px)
    tw, th = hero["torso"]["size"]
    hero_layout = {
        "leg_l": {"pos": (-tw * 0.20, -6), "pivot": hero["leg_l"]["pivot"], "path": f"{BASE}/parts/leg_l.png"},
        "leg_r": {"pos": (tw * 0.20, -6), "pivot": hero["leg_r"]["pivot"], "path": f"{BASE}/parts/leg_r.png"},
        "arm_back": {"pos": (-tw * 0.33, -th * 0.78), "pivot": hero["arm_back"]["pivot"], "path": f"{BASE}/parts/arm_back.png"},
        "torso": {"pos": (0, 0), "pivot": hero["torso"]["pivot"], "path": f"{BASE}/parts/torso.png"},
        "head": {"pos": (0, -th * 0.82), "pivot": hero["head"]["pivot"], "path": f"{BASE}/parts/head.png"},
        "arm_sword": {"pos": (tw * 0.34, -th * 0.80), "pivot": hero["arm_sword"]["pivot"], "path": f"{BASE}/parts/arm_sword.png"},
    }
    hero_order = ["leg_l", "leg_r", "arm_back", "torso", "head", "arm_sword"]
    frames = {
        "rest": composite(hero_layout, hero_order, {}, (260, 330)),
        "walk": composite(hero_layout, hero_order, {"leg_l": 18, "leg_r": -18, "arm_back": -12, "arm_sword": 12, "torso": 3}, (260, 327)),
        "attack": composite(hero_layout, hero_order, {"arm_sword": 50, "torso": 6, "head": -4}, (260, 330)),
        "hurt": composite(hero_layout, hero_order, {"torso": -12, "head": -10, "arm_back": 18, "arm_sword": -22}, (260, 332)),
    }
    sheet = Image.new("RGBA", (520 * 4, 520), (25, 28, 40, 255))
    for i, name in enumerate(["rest", "walk", "attack", "hurt"]):
        sheet.paste(frames[name], (i * 520, 0))
    sheet.save(os.path.join(PREVIEW, "hero_poses.png"))

    bw, bh = enemy["body"]["size"]
    lh = enemy["leg_l"]["size"][1]
    enemy_layout = {
        "leg_l": {"pos": (-bw * 0.20, -(lh - 4)), "pivot": enemy["leg_l"]["pivot"], "path": f"{BASE}/parts_enemy/leg_l.png"},
        "leg_r": {"pos": (bw * 0.20, -(lh - 4)), "pivot": enemy["leg_r"]["pivot"], "path": f"{BASE}/parts_enemy/leg_r.png"},
        "tail": {"pos": (bw * 0.30, -(lh * 0.55 + bh * 0.26)), "pivot": enemy["tail"]["pivot"], "path": f"{BASE}/parts_enemy/tail.png", "pscale": 0.9},
        "arm_l": {"pos": (-bw * 0.44, -(lh * 0.55 + bh * 0.30)), "pivot": enemy["arm_l"]["pivot"], "path": f"{BASE}/parts_enemy/arm_l.png", "pscale": 0.85},
        "arm_r": {"pos": (bw * 0.44, -(lh * 0.55 + bh * 0.30)), "pivot": enemy["arm_r"]["pivot"], "path": f"{BASE}/parts_enemy/arm_r.png", "pscale": 0.85},
        "body": {"pos": (0, -lh * 0.55), "pivot": enemy["body"]["pivot"], "path": f"{BASE}/parts_enemy/body.png"},
    }
    enemy_order = ["leg_l", "leg_r", "tail", "arm_l", "arm_r", "body"]
    eframes = {
        "rest": composite(enemy_layout, enemy_order, {}, (260, 340), scale=0.85),
        "walk": composite(enemy_layout, enemy_order, {"leg_l": 20, "leg_r": -20, "arm_l": -14, "arm_r": 14}, (260, 337), scale=0.85),
    }
    esheet = Image.new("RGBA", (520 * 2, 520), (25, 28, 40, 255))
    for i, name in enumerate(["rest", "walk"]):
        esheet.paste(eframes[name], (i * 520, 0))
    esheet.save(os.path.join(PREVIEW, "enemy_poses.png"))

    meta = {"hero": hero, "enemy": enemy, "hero_layout": {k: {"pos": v["pos"]} for k, v in hero_layout.items()}}
    with open(os.path.join(PREVIEW, "parts_meta.json"), "w") as f:
        json.dump(meta, f, indent=1)
    print("preview saved:", PREVIEW)


if __name__ == "__main__":
    main()
