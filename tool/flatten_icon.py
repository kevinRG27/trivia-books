#!/usr/bin/env python3
from collections import deque
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets" / "icon" / "app_icon_source.jpg"
NAVY = (11, 27, 51)


def is_dark(pixel: tuple[int, int, int]) -> bool:
    r, g, b = pixel
    return r < 40 and g < 40 and b < 45


def main() -> None:
    image = Image.open(SOURCE).convert("RGB")
    pixels = image.load()
    width, height = image.size
    print("corner samples", pixels[0, 0], pixels[width - 1, 0], pixels[0, height - 1])
    seen = set()
    queue = deque([(0, 0), (width - 1, 0), (0, height - 1), (width - 1, height - 1)])
    while queue:
        x, y = queue.popleft()
        if (x, y) in seen or x < 0 or y < 0 or x >= width or y >= height:
            continue
        seen.add((x, y))
        if not is_dark(pixels[x, y]):
            continue
        pixels[x, y] = NAVY
        queue.extend(((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)))
    image.save(SOURCE, quality=95)
    print("flood-filled", len(seen), "pixels")


if __name__ == "__main__":
    main()
