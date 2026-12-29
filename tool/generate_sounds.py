#!/usr/bin/env python3
"""Generate short offline WAV cues for the quiz."""

from __future__ import annotations

import math
import struct
import wave
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / "assets" / "sounds"
RATE = 22050


def write_tone(path: Path, notes: list[tuple[float, float]], volume: float = 0.28) -> None:
    frames = bytearray()
    for freq, duration in notes:
        count = int(RATE * duration)
        for i in range(count):
            envelope = min(1.0, i / 180) * min(1.0, (count - i) / 280)
            sample = int(volume * envelope * 32767 * math.sin(2 * math.pi * freq * i / RATE))
            frames += struct.pack("<h", sample)
    path.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(path), "w") as wav:
        wav.setnchannels(1)
        wav.setsampwidth(2)
        wav.setframerate(RATE)
        wav.writeframes(frames)


def main() -> None:
    write_tone(OUT / "correct.wav", [(660, 0.08), (880, 0.12)])
    write_tone(OUT / "wrong.wav", [(220, 0.16), (165, 0.18)], volume=0.24)
    write_tone(OUT / "finish.wav", [(523, 0.1), (659, 0.1), (784, 0.18)])
    write_tone(OUT / "perfect.wav", [(523, 0.09), (659, 0.09), (784, 0.09), (1046, 0.22)])
    print("wrote quiz sounds")


if __name__ == "__main__":
    main()
