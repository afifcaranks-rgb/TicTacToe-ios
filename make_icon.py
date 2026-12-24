from PIL import Image, ImageDraw

size = 1024
img = Image.new("RGB", (size, size), "#10182f")
draw = ImageDraw.Draw(img)

draw.rounded_rectangle(
    (80, 80, 944, 944),
    radius=180,
    fill="#233b69"
)

draw.line((512, 220, 512, 804), fill="#ffffff", width=22)
draw.line((220, 512, 804, 512), fill="#ffffff", width=22)

draw.line((280, 280, 450, 450), fill="#55d6ff", width=35)
draw.line((450, 280, 280, 450), fill="#55d6ff", width=35)

draw.ellipse((570, 570, 760, 760), outline="#ffb45c", width=35)

img.save(
    "TicTacToe/Assets.xcassets/AppIcon.appiconset/icon.png"
)
