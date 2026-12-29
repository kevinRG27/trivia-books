import shutil

for name in ("convert", "magick", "ffmpeg", "gm", "identify"):
    print(f"{name}: {shutil.which(name)}")
