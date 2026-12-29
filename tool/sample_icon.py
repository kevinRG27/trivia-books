from PIL import Image
im = Image.open("/mnt/c/Users/river/apps-local/trivia-books/assets/icon/app_icon.png")
print(im.mode, im.size)
px = im.load()
w, h = im.size
print(px[0, 0], px[w - 1, 0], px[0, h - 1], px[w // 2, h // 2])
