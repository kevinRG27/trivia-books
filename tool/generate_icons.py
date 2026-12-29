#!/usr/bin/env python3
"""Generate store and launcher icons from the 1024 source art."""

from __future__ import annotations

import os
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets" / "icon" / "app_icon_source.jpg"
OUT_PNG = ROOT / "assets" / "icon" / "app_icon.png"


def save_resized(image: Image.Image, path: Path, size: int) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    resized = image.resize((size, size), Image.Resampling.LANCZOS)
    resized.save(path, format="PNG")


def main() -> None:
    source = Image.open(SOURCE).convert("RGB")
    icon = source.resize((1024, 1024), Image.Resampling.LANCZOS)
    OUT_PNG.parent.mkdir(parents=True, exist_ok=True)
    icon.save(OUT_PNG, format="PNG")

    android_sizes = {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }
    for folder, size in android_sizes.items():
        save_resized(icon, ROOT / "android" / "app" / "src" / "main" / "res" / folder / "ic_launcher.png", size)

    ios_dir = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    ios_files = {
        "Icon-App-20x20@1x.png": 20,
        "Icon-App-20x20@2x.png": 40,
        "Icon-App-20x20@3x.png": 60,
        "Icon-App-29x29@1x.png": 29,
        "Icon-App-29x29@2x.png": 58,
        "Icon-App-29x29@3x.png": 87,
        "Icon-App-40x40@1x.png": 40,
        "Icon-App-40x40@2x.png": 80,
        "Icon-App-40x40@3x.png": 120,
        "Icon-App-60x60@2x.png": 120,
        "Icon-App-60x60@3x.png": 180,
        "Icon-App-76x76@1x.png": 76,
        "Icon-App-76x76@2x.png": 152,
        "Icon-App-83.5x83.5@2x.png": 167,
        "Icon-App-1024x1024@1x.png": 1024,
    }
    for name, size in ios_files.items():
        save_resized(icon, ios_dir / name, size)

    launch_dir = ROOT / "ios" / "Runner" / "Assets.xcassets" / "LaunchImage.imageset"
    save_resized(icon, launch_dir / "LaunchImage.png", 168)
    save_resized(icon, launch_dir / "LaunchImage@2x.png", 336)
    save_resized(icon, launch_dir / "LaunchImage@3x.png", 504)

    web_dir = ROOT / "web" / "icons"
    save_resized(icon, ROOT / "web" / "favicon.png", 32)
    save_resized(icon, web_dir / "Icon-192.png", 192)
    save_resized(icon, web_dir / "Icon-512.png", 512)
    save_resized(icon, web_dir / "Icon-maskable-192.png", 192)
    save_resized(icon, web_dir / "Icon-maskable-512.png", 512)

    print(f"Wrote icons from {SOURCE}")


if __name__ == "__main__":
    os.chdir(ROOT)
    main()
