# Convierte Allegro/Media/*.tga a PNG para el render: python3 tools/sim/media.py <carpeta de salida>
import os, sys
from PIL import Image
out = os.path.join(sys.argv[1], 'media')
os.makedirs(out, exist_ok=True)
MEDIA = os.path.join('Allegro', 'Media')
for n in os.listdir(MEDIA):
    if n.lower().endswith('.tga'):
        Image.open(os.path.join(MEDIA, n)).save(os.path.join(out, n[:-4] + '.png'))
