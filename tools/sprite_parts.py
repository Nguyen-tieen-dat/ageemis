#!/usr/bin/env python3
"""Tach bo phan tu sheet sprite ("bo phan thao roi") cho Skeleton2D rig.

- Nhap: sprites/source/{hero,enemy}_parts_sheet.png (luoi 3x2, moi o co 1+ manh)
- Cat nen theo mau nen that, tach o luoi, tach blob trong tung o (o co the
  chua 2 manh, vi du 2 ung), trim ve bbox tung manh
- Pivot tung manh dat theo ty le bbox (sua trong cau hinh SHEETS)
- Giam size, luu vao sprites/parts/ (hero) va sprites/parts_enemy/ (quai)
- Ve preview lap rap rest/walk/attack/hurt de kiem bang mat
"""
import json
import os
from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASE = os.path.join(ROOT, "game", "sprites")
PREVIEW = os.path.join(ROOT, "_preview")

# moi manh: {cell: (dong, cot), blob: "largest" hoac chi so (trai->phai), pivot: ty le bbox}
SHEETS = {
    "hero": {
        "file": "hero_parts_sheet.png",
        "out": "parts",
        "scale": 0.16,
        "grid": (2, 3),
        "parts": {
            "head": {"cell": (0, 0), "blob": "largest", "pivot": (0.5, 1.0)},
            "torso": {"cell": (0, 1), "blob": "largest", "pivot": (0.5, 1.0)},
            "arm_back": {"cell": (0, 2), "blob": "largest", "pivot": (0.88, 0.08)},
            "arm_sword": {"cell": (1, 0), "blob": "largest", "pivot": (0.5, 0.95)},
            "leg_l": {"cell": (1, 1), "blob": 0, "pivot": (0.5, 0.05)},
            "leg_r": {"cell": (1, 1), "blob": 1, "pivot": (0.5, 0.05)},
        },
    },
    "enemy": {
        "file": "enemy_parts_sheet.png",
        "out": "parts_enemy",
        "scale": 0.22,
        "grid": (2, 3),
        "parts": {
            "body": {"cell": (0, 0), "blob": "largest", "pivot": (0.5, 0.95)},
            "arm_l": {"cell": (0, 2), "blob": "largest", "pivot": (0.92, 0.10)},
            "arm_r": {"cell": (0, 1), "blob": "largest", "pivot": (0.08, 0.10)},
            "leg_l": {"cell": (1, 0), "blob": "largest", "pivot": (0.6, 0.06)},
            "leg_r": {"cell": (1, 1), "blob": "largest", "pivot": (0.4, 0.06)},
            "tail": {"cell": (1, 2), "blob": "largest", "pivot": (0.08, 0.8)},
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


def find_blobs(img):
    """Tra ve danh sach blob (list toa do), sap xep theo tam ngang trai->phai."""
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
    blobs.sort(key=lambda c: sum(p[0] for p in c) / len(c))
    return blobs


def take_blob(cell, choice):
    """Giu lai blob chon trong o, xoa cac blob khac; tra ve anh bbox cua blob."""
    blobs = [b for b in find_blobs(cell) if len(b) >= 40]
    if not blobs:
        return cell
    if choice == "largest":
        keep = max(blobs, key=len)
    else:
        keep = blobs[int(choice)] if int(choice) < len(blobs) else blobs[-1]
    keep_set = set(keep)
    px = cell.load()
    for blob in blobs:
        if blob is keep:
            continue
        for x, y in blob:
            px[x, y] = (0, 0, 0, 0)
    xs = [p[0] for p in keep]
    ys = [p[1] for p in keep]
    return cell.crop((min(xs), min(ys), max(xs) + 1, max(ys) + 1))


def extract(sheet_name):
    cfg = SHEETS[sheet_name]
    full, bg = key_background(Image.open(os.path.join(BASE, "source", cfg["file"])))
    w, h = full.size
    rows, cols = cfg["grid"]
    cw, ch = w // cols, h // rows
    out_dir = os.path.join(BASE, cfg["out"])
    os.makedirs(out_dir, exist_ok=True)
    parts = {}
    for name, spec in cfg["parts"].items():
        row, col = spec["cell"]
        cell = full.crop((col * cw, row * ch, (col + 1) * cw, (row + 1) * ch))
        part = take_blob(cell.copy(), spec["blob"])
        s = cfg["scale"]
        part = part.resize((max(1, int(part.width * s)), max(1, int(part.height * s))), Image.BOX)
        clean_alpha(part, bg)
        part.save(os.path.join(out_dir, f"{name}.png"), optimize=True)
        pfx, pfy = spec["pivot"]
        pivot = (part.width * pfx, part.height * pfy)
        parts[name] = {"size": part.size, "pivot": pivot}
        print(f"{sheet_name}/{name}: {part.size} pivot=({pivot[0]:.1f},{pivot[1]:.1f})")
    return parts


def composite(parts, order, angles, origin, zoom=2.0, canvas=(520, 560)):
    img = Image.new("RGBA", canvas, (35, 40, 55, 255))
    for name in order:
        d = parts[name]
        big = d["img"].resize((int(d["img"].width * zoom), int(d["img"].height * zoom)), Image.NEAREST)
        piv = (d["pivot"][0] * zoom, d["pivot"][1] * zoom)
        ox = origin[0] + d["pos"][0] * zoom - piv[0]
        oy = origin[1] + d["pos"][1] * zoom - piv[1]
        layer = Image.new("RGBA", img.size, (0, 0, 0, 0))
        layer.alpha_composite(big, (int(ox), int(oy)))
        angle = angles.get(name, 0.0)
        if abs(angle) > 0.01:
            layer = layer.rotate(-angle, center=(ox + piv[0], oy + piv[1]), resample=Image.BILINEAR)
        img.alpha_composite(layer)
    return img


def main():
    os.makedirs(PREVIEW, exist_ok=True)
    hero = extract("hero")
    enemy = extract("enemy")

    for name in hero:
        hero[name]["img"] = Image.open(os.path.join(BASE, "parts", f"{name}.png"))
    for name in enemy:
        enemy[name]["img"] = Image.open(os.path.join(BASE, "parts_enemy", f"{name}.png"))

    tw, th = hero["torso"]["size"]
    hero_layout = {
        "leg_l": {"pos": (-tw * 0.22, -6), "img": hero["leg_l"]["img"], "pivot": hero["leg_l"]["pivot"]},
        "leg_r": {"pos": (tw * 0.22, -6), "img": hero["leg_r"]["img"], "pivot": hero["leg_r"]["pivot"]},
        "arm_back": {"pos": (-tw * 0.36, -th * 0.80), "img": hero["arm_back"]["img"], "pivot": hero["arm_back"]["pivot"]},
        "torso": {"pos": (0, 0), "img": hero["torso"]["img"], "pivot": hero["torso"]["pivot"]},
        "head": {"pos": (0, -th * 0.85), "img": hero["head"]["img"], "pivot": hero["head"]["pivot"]},
        "arm_sword": {"pos": (tw * 0.36, -th * 0.78), "img": hero["arm_sword"]["img"], "pivot": hero["arm_sword"]["pivot"]},
    }
    hero_order = ["leg_l", "leg_r", "arm_back", "torso", "head", "arm_sword"]
    frames = {
        "rest": composite(hero_layout, hero_order, {}, (260, 380)),
        "walk": composite(hero_layout, hero_order, {"leg_l": 22, "leg_r": -22, "arm_back": -16, "arm_sword": 16, "torso": 4}, (260, 377)),
        "attack": composite(hero_layout, hero_order, {"arm_sword": 55, "torso": 10, "head": -6, "arm_back": -14}, (260, 380)),
        "hurt": composite(hero_layout, hero_order, {"torso": -12, "head": -10, "arm_back": 18, "arm_sword": -24}, (260, 382)),
    }
    sheet = Image.new("RGBA", (520 * 4, 560), (25, 28, 40, 255))
    for i, name in enumerate(["rest", "walk", "attack", "hurt"]):
        sheet.paste(frames[name], (i * 520, 0))
    sheet.save(os.path.join(PREVIEW, "hero_poses.png"))

    bw, bh = enemy["body"]["size"]
    lh = enemy["leg_l"]["size"][1]
    enemy_layout = {
        "leg_l": {"pos": (-bw * 0.22, -(lh * 0.9)), "img": enemy["leg_l"]["img"], "pivot": enemy["leg_l"]["pivot"]},
        "leg_r": {"pos": (bw * 0.22, -(lh * 0.9)), "img": enemy["leg_r"]["img"], "pivot": enemy["leg_r"]["pivot"]},
        "tail": {"pos": (bw * 0.32, -(lh * 0.9 + bh * 0.30)), "img": enemy["tail"]["img"], "pivot": enemy["tail"]["pivot"]},
        "arm_l": {"pos": (-bw * 0.50, -(lh * 0.9 + bh * 0.42)), "img": enemy["arm_l"]["img"], "pivot": enemy["arm_l"]["pivot"]},
        "arm_r": {"pos": (bw * 0.50, -(lh * 0.9 + bh * 0.42)), "img": enemy["arm_r"]["img"], "pivot": enemy["arm_r"]["pivot"]},
        "body": {"pos": (0, -(lh * 0.9)), "img": enemy["body"]["img"], "pivot": enemy["body"]["pivot"]},
    }
    enemy_order = ["leg_l", "leg_r", "tail", "arm_l", "arm_r", "body"]
    eframes = {
        "rest": composite(enemy_layout, enemy_order, {}, (260, 400), zoom=1.8),
        "walk": composite(enemy_layout, enemy_order, {"leg_l": 22, "leg_r": -22, "arm_l": -18, "arm_r": 18, "tail": -10, "body": 2}, (260, 397), zoom=1.8),
    }
    esheet = Image.new("RGBA", (520 * 2, 560), (25, 28, 40, 255))
    for i, name in enumerate(["rest", "walk"]):
        esheet.paste(eframes[name], (i * 520, 0))
    esheet.save(os.path.join(PREVIEW, "enemy_poses.png"))
    print("preview saved:", PREVIEW)


if __name__ == "__main__":
    main()
