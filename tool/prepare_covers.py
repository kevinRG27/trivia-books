#!/usr/bin/env python3
"""Create original portrait covers from each book's scene art."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
BACKGROUNDS = ROOT / "assets" / "backgrounds"
COVERS = ROOT / "assets" / "covers"

BOOKS = [
    ("cien-anos", "cien-anos.jpg", "Cien años de soledad", "Gabriel García Márquez"),
    ("amor-colera", "amor-colera.jpg", "El amor en los tiempos del cólera", "Gabriel García Márquez"),
    ("casa-espiritus", "casa-espiritus.jpg", "La casa de los espíritus", "Isabel Allende"),
    ("ficciones", "ficciones.jpg", "Ficciones", "Jorge Luis Borges"),
    ("aleph", "aleph.jpg", "El Aleph", "Jorge Luis Borges"),
    ("rayuela", "rayuela.jpg", "Rayuela", "Julio Cortázar"),
    ("ciudad-perros", "ciudad-perros.jpg", "La ciudad y los perros", "Mario Vargas Llosa"),
    ("veinte-poemas", "veinte-poemas.jpg", "Veinte poemas de amor", "Pablo Neruda"),
    ("principe-niebla", "principe-niebla.jpg", "El príncipe de la niebla", "Carlos Ruiz Zafón"),
    ("palacio-medianoche", "palacio-medianoche.jpg", "El palacio de la medianoche", "Carlos Ruiz Zafón"),
    ("luces-septiembre", "luces-septiembre.jpg", "Las luces de septiembre", "Carlos Ruiz Zafón"),
    ("marina", "marina.jpg", "Marina", "Carlos Ruiz Zafón"),
    ("sombra-viento", "sombra-viento.jpg", "La sombra del viento", "Carlos Ruiz Zafón"),
    ("juego-angel", "juego-angel.jpg", "El juego del ángel", "Carlos Ruiz Zafón"),
    ("prisionero-cielo", "prisionero-cielo.jpg", "El prisionero del cielo", "Carlos Ruiz Zafón"),
    ("laberinto-espiritus", "laberinto-espiritus.jpg", "El laberinto de los espíritus", "Carlos Ruiz Zafón"),
    ("ciudad-vapor", "ciudad-vapor.jpg", "La ciudad de vapor", "Carlos Ruiz Zafón"),
]


def _font(size: int) -> ImageFont.ImageFont:
    for candidate in (
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf",
        "C:/Windows/Fonts/arialbd.ttf",
    ):
        path = Path(candidate)
        if path.exists():
            return ImageFont.truetype(str(path), size)
    return ImageFont.load_default()


def _wrap(draw: ImageDraw.ImageDraw, text: str, font: ImageFont.ImageFont, width: int) -> list[str]:
    words = text.split()
    lines: list[str] = []
    current = ""
    for word in words:
        trial = word if not current else f"{current} {word}"
        if draw.textlength(trial, font=font) <= width:
            current = trial
        else:
            if current:
                lines.append(current)
            current = word
    if current:
        lines.append(current)
    return lines or [text]


def make_cover(source: Path, title: str, author: str, dest: Path) -> None:
    image = Image.open(source).convert("RGB")
    target_w, target_h = 480, 720
    scale = max(target_w / image.width, target_h / image.height)
    resized = image.resize((int(image.width * scale), int(image.height * scale)), Image.Resampling.LANCZOS)
    left = (resized.width - target_w) // 2
    top = (resized.height - target_h) // 2
    cover = resized.crop((left, top, left + target_w, top + target_h))

    overlay = Image.new("RGBA", cover.size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(overlay)
    for y in range(target_h):
        alpha = 0
        if y > 430:
            alpha = int(210 * ((y - 430) / (target_h - 430)))
        elif y < 70:
            alpha = int(90 * (1 - y / 70))
        draw.line([(0, y), (target_w, y)], fill=(5, 6, 13, alpha))

    draw.rectangle((18, 18, target_w - 19, target_h - 19), outline=(77, 226, 255, 180), width=3)
    draw.rectangle((26, 26, target_w - 27, target_h - 27), outline=(155, 123, 255, 110), width=1)

    title_font = _font(34)
    author_font = _font(18)
    lines = _wrap(draw, title, title_font, target_w - 72)
    text_y = target_h - 56 - (len(lines) * 40)
    for line in lines:
        line_w = draw.textlength(line, font=title_font)
        draw.text(((target_w - line_w) / 2, text_y), line, font=title_font, fill=(232, 247, 255, 255))
        text_y += 40
    author_w = draw.textlength(author, font=author_font)
    draw.text(((target_w - author_w) / 2, target_h - 48), author, font=author_font, fill=(155, 176, 201, 255))

    finished = Image.alpha_composite(cover.convert("RGBA"), overlay).convert("RGB")
    dest.parent.mkdir(parents=True, exist_ok=True)
    finished.save(dest, "JPEG", quality=88)


def main() -> None:
    COVERS.mkdir(parents=True, exist_ok=True)
    for book_id, background, title, author in BOOKS:
        make_cover(BACKGROUNDS / background, title, author, COVERS / f"{book_id}.jpg")
        print(f"wrote {book_id}.jpg")


if __name__ == "__main__":
    main()
