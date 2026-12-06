# Convierte Media/*.tga a PNG para el render: python3 tools/sim/media.py <carpeta de salida>
import os, sys
from PIL import Image
out = os.path.join(sys.argv[1], 'media')
os.makedirs(out, exist_ok=True)
for n in os.listdir('Media'):
    if n.lower().endswith('.tga'):
        Image.open(os.path.join('Media', n)).save(os.path.join(out, n[:-4] + '.png'))
