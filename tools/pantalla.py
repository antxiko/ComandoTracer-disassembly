#!/usr/bin/env python3
"""De colores del MSX a RGB, y a fichero."""
import numpy as np
from PIL import Image

PALETA = [(0, 0, 0), (0, 0, 0), (33, 200, 66), (94, 220, 120), (84, 85, 237), (125, 118, 252), (212, 82, 77), (66, 235, 245), (252, 85, 84),
          (255, 121, 120), (212, 193, 84), (230, 206, 128), (33, 176, 59), (201, 91, 186), (204, 204, 204), (255, 255, 255)]


def imagen(l, z=1):
    im = Image.new("P", (len(l[0]), len(l)))
    im.putpalette([v for c in PALETA for v in c])
    im.putdata([c for f in l for c in f])
    return im.resize((im.width * z, im.height * z), Image.NEAREST) if z != 1 else im


def guarda(l, ruta, z=1):
    imagen(l, z).save(ruta, optimize=True)


def pantalla_vram(v, borde=1, con_sprites=True):
    """La pantalla entera desde la VRAM en SCREEN 2: dibujos en 0, colores en 0x2000, nombres en 0x1800 y sprites de 16x16 en 0x1B00 y 0x3800."""
    d = np.frombuffer(bytes(v), np.uint8)
    n = d[0x1800:0x1B00].astype(int) + np.repeat(np.arange(3) * 256, 256)
    q = n[:, None] * 8 + np.arange(8)
    p, c = np.unpackbits(d[q][..., None], axis=2), d[0x2000 + q]                 # 768 x 8 x 8 y 768 x 8
    k = np.where(p, (c >> 4)[..., None], (c & 15)[..., None])
    k[k == 0] = borde
    out = k.reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256).tolist()
    if con_sprites:
        fichas = []
        for i in range(32):
            f = v[0x1B00 + 4 * i:0x1B04 + 4 * i]
            if f[0] == 0xD0:
                break
            fichas.append(f)
        for sy, sx, n, c in reversed(fichas):
            for y in range(16):
                yy = (sy + 1 + y) & 255
                if yy >= 192 or not c & 15:
                    continue
                for x in range(16):
                    if v[0x3800 + (n & 0xFC) * 8 + (x >> 3) * 16 + y] >> (7 - (x & 7)) & 1:
                        xx = sx + x - (32 if c & 0x80 else 0)
                        if 0 <= xx < 256:
                            out[yy][xx] = c & 15
    return out
