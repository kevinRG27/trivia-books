#!/usr/bin/env python3
from pathlib import Path
from PIL import Image

SRC = Path("/mnt/c/Users/river/.cursor/projects/c-Users-river-apps-local/assets")
DEST = Path("/mnt/c/Users/river/apps-local/trivia-books/assets/backgrounds")
NAMES = [
    "bg-home",
    "bg-ggm",
    "bg-allende",
    "bg-borges",
    "bg-cortazar",
    "bg-vargas",
    "bg-neruda",
    "bg-zafon",
    "bg-cien-anos",
    "bg-amor-colera",
    "bg-casa-espiritus",
    "bg-ficciones",
    "bg-aleph",
    "bg-rayuela",
    "bg-ciudad-perros",
    "bg-veinte-poemas",
    "bg-principe-niebla",
    "bg-palacio-medianoche",
    "bg-luces-septiembre",
    "bg-marina",
    "bg-sombra-viento",
    "bg-juego-angel",
    "bg-prisionero-cielo",
    "bg-laberinto-espiritus",
    "bg-ciudad-vapor",
]


def main() -> None:
    DEST.mkdir(parents=True, exist_ok=True)
    for name in NAMES:
        source = SRC / f"{name}.jpg"
        image = Image.open(source).convert("RGB")
        image.thumbnail((1080, 1920))
        out = DEST / f"{name.replace('bg-', '')}.jpg"
        image.save(out, format="JPEG", quality=82, optimize=True)
        print(out.name, out.stat().st_size)


if __name__ == "__main__":
    main()
