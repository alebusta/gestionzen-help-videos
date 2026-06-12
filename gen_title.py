from PIL import Image, ImageDraw, ImageFont

W, H = 1920, 1080
img = Image.new("RGB", (W, H), (248, 250, 252))  # slate-50

draw = ImageDraw.Draw(img)
# Fondo suave con gradiente
for i in range(H):
    r = int(37 + (248-37) * i / H)
    g = int(99 + (250-99) * i / H)
    b = int(235 + (252-235) * i / H)
    draw.line([(0, i), (W, i)], fill=(r, g, b))

# Barra decorativa
draw.rectangle([0, H//2 - 8, W, H//2 + 8], fill=(37, 99, 235))

# Título
try:
    font_title = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 72)
    font_sub = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 36)
except:
    font_title = ImageFont.load_default()
    font_sub = font_title

# Centrar texto
title = "Crear una Comunidad"
sub = "Centro de Ayuda · GestiónZen"

bbox = draw.textbbox((0, 0), title, font=font_title)
tw = bbox[2] - bbox[0]
draw.text(((W - tw) // 2, H//2 - 120), title, fill=(30, 41, 59), font=font_title)

bbox = draw.textbbox((0, 0), sub, font=font_sub)
sw = bbox[2] - bbox[0]
draw.text(((W - sw) // 2, H//2 + 40), sub, fill=(100, 116, 139), font=font_sub)

img.save("/home/ubuntu/projects/gestionzen-help-videos/slides/01-title.png")
print("✅ Slide título generado")
