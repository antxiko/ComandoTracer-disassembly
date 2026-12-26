#!/usr/bin/env python3
"""Las imagenes fijas de Comando Tracer, dibujadas con los datos de la cinta: hojas de dibujos (tools/formatos.py), pantallas (tools/pintor.py) y los
mapas de los tres planetas.

Uso: imagenes.py <carpeta> [nombre ...]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from formatos import M, color  # noqa: E402
from pantalla import PALETA, guarda, pantalla_vram  # noqa: E402

FONDO, TINTA, AVISO, FLOJA = (44, 44, 72), (235, 235, 240), (255, 220, 90), (160, 160, 190)
PAL = np.array(PALETA, np.uint8)


def fuente(n):
    try:
        return ImageFont.truetype("C:/Windows/Fonts/consolab.ttf", n)
    except OSError:
        return ImageFont.load_default()


# ---------------------------------------------------------------- hojas de dibujos
def suelto(a, ancho, alto, z=4, tinta=(255, 255, 255)):
    im = Image.new("RGB", (8 * ancho, alto), FONDO)
    for y, (k, p) in enumerate(F.sprite(a, ancho, alto)):
        kb, pb = P.bits(k), P.bits(p)
        for x in range(8 * ancho):
            if pb[x]:
                im.putpixel((x, y), tinta)
            elif not kb[x]:
                im.putpixel((x, y), (0, 0, 0))
    return im.resize((im.width * z, im.height * z), Image.NEAREST)


def hoja(filas, z=4, hueco=8):
    """filas: [[(direccion, ancho, alto)]]"""
    ims = [[suelto(*s, z=z) for s in f] for f in filas]
    w = max(sum(i.width + hueco for i in f) for f in ims) + hueco
    h = sum(max(i.height for i in f) + hueco for f in ims) + hueco
    o, y = Image.new("RGB", (w, h), FONDO), hueco
    for f in ims:
        x = hueco
        for i in f:
            o.paste(i, (x, y))
            x += i.width + hueco
        y += max(i.height for i in f) + hueco
    return o


def tipo(n):
    return [(F.dibujo_de_tipo(n, k), 3, 16) for k in range(4)]


def monocromo(a, ancho, alto, z, columnas, n, hueco=2):
    """n dibujos de ancho x alto, sin mascara, seguidos en la cinta."""
    f = -(-n // columnas)
    o = Image.new("RGB", (columnas * (8 * ancho + hueco) + hueco, f * (alto + hueco) + hueco), FONDO)
    for i in range(n):
        d = P.bits(M.tira(a + i * ancho * alto, ancho * alto)).reshape(alto, 8 * ancho)
        o.paste(Image.fromarray(np.where(d[..., None], 255, 0).astype(np.uint8).repeat(3, 2)), (hueco + i % columnas * (8 * ancho + hueco), hueco + i // columnas * (alto + hueco)))
    return o.resize((o.width * z, o.height * z), Image.NEAREST)


def casillas(p):
    """Las casillas del fondo lejano, con los colores que les pide el mapa."""
    usadas = sorted({(M.b(F.MAPA[p] + i) & 63, M.b(F.MAPA[p] + i) >> 6) for i in range(1280)})
    o = Image.new("RGB", (16 * 10 + 2, -(-len(usadas) // 16) * 10 + 2), FONDO)
    for q, (i, c) in enumerate(usadas):
        a = F.CASILLAS[p] + 12 * i
        v = color(M.b(a + 8 + c))
        o.paste(Image.fromarray(PAL[np.where(P.bits(M.tira(a, 8)).reshape(8, 8), v >> 4, v & 15)]), (2 + q % 16 * 10, 2 + q // 16 * 10))
    return o.resize((o.width * 4, o.height * 4), Image.NEAREST)


def con_colores(a, z=3):
    """Un dibujo con sus atributos (0xD3A3)."""
    h, w, lin, attr = F.dibujo(a)
    im = np.zeros((h, 8 * w), np.uint8)
    for y in range(h):
        d = P.bits(lin[y])
        for x in range(w):
            c = color(attr[y // 8][x])
            im[y, 8 * x:8 * x + 8] = np.where(d[8 * x:8 * x + 8], c >> 4, c & 15)
    i = Image.fromarray(PAL[im])
    return i.resize((i.width * z, i.height * z), Image.NEAREST)


def al_lado(ims, hueco=12):
    o = Image.new("RGB", (sum(i.width + hueco for i in ims) + hueco, max(i.height for i in ims) + 2 * hueco), FONDO)
    x = hueco
    for i in ims:
        o.paste(i, (x, hueco))
        x += i.width + hueco
    return o


def sprite_vdp(n, tinta):
    d = M.tira(0x9CB3 + 32 * n, 32)
    im = Image.new("RGB", (16, 16), (0, 0, 0))
    for y in range(16):
        for x in range(16):
            if d[(x >> 3) * 16 + y] >> (7 - (x & 7)) & 1:
                im.putpixel((x, y), PALETA[tinta])
    return im.resize((96, 96), Image.NEAREST)


HOJAS = {
    "tanque": lambda: hoja([[(0x178E + 96 * i, 3, 16) for i in range(5)], [(0x178E + 96 * i, 3, 16) for i in range(5, 10)]]),
    "cabina_plataforma_piedra": lambda: hoja([[(F.dibujo_de_tipo(t), 4, 24) for t in (4, 5, 6)]]),
    "disparos_y_llama": lambda: hoja([[(0x24CE, 1, 8)] + [(0x244E + 32 * i, 2, 8) for i in range(4)] + [(0x24DE + 16 * i, 1, 8) for i in range(4)]], 6),
    "objetos": lambda: hoja([tipo(t) for t in (7, 8, 9, 10)]),
    "enemigos_alfard": lambda: hoja([tipo(t) for t in (15, 16, 17, 18)]),
    "enemigos_zorax": lambda: hoja([tipo(t) for t in (11, 12, 13, 14)]),
    "enemigos_grisum": lambda: hoja([tipo(t) for t in (19, 20, 21, 22)]),
    "explosion_y_cascote": lambda: hoja([[(0x3D1E + 96 * i, 3, 16) for i in range(6)], [(0xAB76 + 16 * i, 2, 4) for i in range(4)]]),
    "letras": lambda: monocromo(0x58C0, 1, 8, 4, 15, 60),
    "tambor_de_cifras": lambda: monocromo(0x5AA1, 1, 16, 4, 10, 10),
    "casillas_alfard": lambda: casillas(1), "casillas_zorax": lambda: casillas(2), "casillas_grisum": lambda: casillas(3),
    "rotulo_tracer": lambda: con_colores(0x6413, 4), "rotulo_zeus": lambda: con_colores(0x5B50, 4), "tablero_de_abajo": lambda: con_colores(0x5C72, 4),
    "planeta_alfard": lambda: con_colores(0x5F3D, 5), "planeta_zorax": lambda: con_colores(0x5E5A, 5), "planeta_grisum": lambda: grisum(),
    "avisos_de_ayuda": lambda: al_lado([con_colores(0x614D, 5), con_colores(0x61A0, 5)]),
    "maquina_de_la_cabina": lambda: al_lado([con_colores(0x61F3, 4), con_colores(0x63ED, 4)]),
    "sprites_del_vdp": lambda: al_lado([sprite_vdp(0, 15), sprite_vdp(1, 6), sprite_vdp(1, 12), sprite_vdp(1, 14)]),
}


def grisum():
    """Los dos trozos, como los pone 0xBE87: el de arriba en (10, 15) y el resto en (12, 12)."""
    a, b = con_colores(0x5FCF, 1), con_colores(0x6007, 1)
    o = Image.new("RGB", (48, 64), PALETA[1])
    o.paste(a, (24, 0)), o.paste(b, (0, 16))
    return o.resize((240, 320), Image.NEAREST)


# ---------------------------------------------------------------- pantallas
def portada():
    with open(os.path.join(F.W, "portada.raw"), "rb") as f:
        r = f.read()
    v = bytearray(16384)
    v[:0x1800], v[0x1800:0x1B00] = r[:0x1800], bytes(range(256)) * 3
    v[0x1B00] = 0xD0
    t = r[0xB7EE - 0x9C40:0xB7FE - 0x9C40]
    for i in range(768):
        c = r[0x1800 + i]
        b = 8 if c & 0x40 else 0
        v[0x2000 + 8 * i:0x2008 + 8 * i] = bytes([t[b + (c & 7)] << 4 | t[b + (c >> 3 & 7)]]) * 8
    return v


class Tomas:
    """Las pantallas del juego: las pinta el espejo con los datos de la cinta, y tienen que salir igual que en la VRAM."""

    def __init__(self, d, cuales):
        self.d, self.cuales = d, cuales

    def foto(self, g, n):
        mal = g.coteja()
        if mal:
            raise SystemExit("%s: %d bytes distintos" % (n, mal))
        self.sale(n, pantalla_vram(g.V.v))

    def sale(self, n, l):
        if not self.cuales or n in self.cuales:
            guarda(l, os.path.join(self.d, n + ".png"), 2)
            print("  " + n)

    def todas(self):
        g = P.Espejo().hasta_titulos()
        self.foto(g, "titulos")
        g.hasta_menu()
        self.foto(g, "menu")
        s = g.guarda()
        g.aprieta("2")
        g.hasta_pc(0xBBAD)
        g.aprieta()
        g.hasta_pc(0xBB74)
        self.foto(g, "menu_con_palanca")
        g.vuelve(s)
        self.definir(g)
        g.vuelve(s)
        g.a_jugar()
        self.foto(g, "planetas")
        planetas = g.guarda()
        for p in (1, 2):
            g.vuelve(planetas)
            g.elige_hasta(p, 0xC23F)
            if p == 1:
                self.foto(g, "rotulo_de_fase")
            g.aprieta()
            g.hasta_pc(0x9971)
            g.vuelta()
            self.foto(g, "salida_" + F.NOMBRES[p].lower())

    def definir(self, g):
        """3: pide las siete teclas; aqui, a medias, con las cuatro primeras elegidas."""
        g.aprieta("3")
        g.hasta_pc(0xBC70)
        g.aprieta()
        g.hasta_pc(0xD4AD)
        for f, b in ((5, 3), (3, 0), (4, 6), (2, 6)):
            g.pulsa((f, b))
            g.hasta_pc(0xBC94)
            g.pulsa()
            g.hasta_pc(0xD4AD)
        self.foto(g, "definir_teclas")


# ---------------------------------------------------------------- mapas
TXT = {"es": {"cab": "CABINA %d", "nave": "P", "piedra": "piedra", "fin": "PLATAFORMA (P)", "sale": "SALIDA", "tipos": {
    7: "POW: 8 de energía", 8: "reloj: lo para", 9: "cilindro rojo, verde o blanco", 10: "ayuda: invulnerable o disparo continuo"},
    "tit": "%s  -  FASE %d  -  %d cabinas  -  reloj: %d", "pts": "%d puntos", "obj": "SALE EN TODO EL PLANETA:",
    "nota": "Las piedras están siempre en esos sitios, pero a una de cuatro alturas, al azar", "mueve": {
        11: "asoma del suelo", 12: "cruza y cae a tu altura", 13: "corre y salta", 14: "persigue", 15: "va, viene y rebota", 16: "va y viene",
        17: "da botes", 18: "sube ondulando", 19: "va, viene y rebota", 20: "persigue", 21: "va y viene", 22: "asoma del suelo"}},
    "en": {"cab": "BOOTH %d", "nave": "P", "piedra": "rock", "fin": "PLATFORM (P)", "sale": "START", "tipos": {
        7: "POW: 8 energy", 8: "clock: stops it", 9: "red, green or white cylinder", 10: "aid: invulnerable or autofire"},
    "tit": "%s  -  STAGE %d  -  %d booths  -  clock: %d", "pts": "%d points", "obj": "FOUND ALL OVER THE PLANET:",
    "nota": "Rocks are always in those places, but at one of four heights, at random", "mueve": {
        11: "pops out of the ground", 12: "crosses and drops on you", 13: "runs and jumps", 14: "chases you", 15: "back and forth, bouncing", 16: "back and forth",
        17: "bounces along", 18: "rises swaying", 19: "back and forth, bouncing", 20: "chases you", 21: "back and forth", 22: "pops out of the ground"}}}
RELOJ = {1: 200, 2: 300, 3: 400}                          # 0xC177, 0xC13F y 0xC1B4
ANCHO, FILAS = 2048, 4


def decorado(p, ancho=2048):
    """Cielo, fondo lejano, llanura y suelo: 120 lineas. El fondo da una vuelta cada 2.048 puntos."""
    im = np.zeros((120, ancho), np.uint8)
    e = F.ESCENARIO[p]
    for y in range(24):
        im[y] = (M.b(e + 40 + y) & 15) or 1
    puntos, col = P.fondo_en_puntos(p)
    x = np.arange(ancho) % 2048
    c = col[:, x >> 3].repeat(8, 0)
    im[24:64] = np.where(puntos[:, x], c >> 4, c & 15)
    for y in range(40):
        c = color(M.b(e + 67 + y // 8))
        im[64 + y] = np.where(np.tile(P.bits([M.b(e + y)]), ancho // 8), c >> 4, c & 15)
    s = P.suelo_en_puntos(p)
    for y in range(16):
        c = M.b(e + 74 + y)
        im[104 + y] = np.where(np.tile(s[y], ancho // 32), c >> 4, c & 15)
    im[im == 0] = 1
    return im


def pega(im, a, ancho, alto, x, y):
    """Como en el juego: el dibujo no lleva color, toma el de la casilla. Aqui, blanco y negro."""
    for f, (k, p) in enumerate(F.sprite(a, ancho, alto)):
        kb, pb = P.bits(k), P.bits(p)
        for q in range(8 * ancho):
            if 0 <= y + f < im.shape[0]:
                if pb[q]:
                    im[y + f, (x + q) % im.shape[1]] = 15
                elif not kb[q]:
                    im[y + f, (x + q) % im.shape[1]] = 1


def mapa(p, idioma):
    t = TXT[idioma]
    n = F.cabinas(p)
    mundo = np.tile(decorado(p), (1, FILAS))
    ocupado = {x // 256 for x, _i in n}
    # Y de pantalla: el bufer empieza en la linea 64, que aqui es la 24
    for x, i in n:
        pega(mundo, F.dibujo_de_tipo(5 if i == len(n) - 1 else 4), 4, 24, x, 120 - 40)
    dudosas = [256 * k for k in range(0, 32, 2) if k not in ocupado]
    for x in dudosas:
        pega(mundo, F.dibujo_de_tipo(6), 4, 24, x, 96 - 40)
    pega(mundo, 0x178E, 3, 16, 232, 128 - 40)
    margen, paso = 70, 120 + 74
    g, m = fuente(36), fuente(30)
    im = Image.new("RGB", (ANCHO + 2 * 20, margen + FILAS * paso + 330), (24, 24, 34))
    d = ImageDraw.Draw(im)
    d.text((20, 14), t["tit"] % (F.NOMBRES[p].upper(), p, len(n) - 1, RELOJ[p]), font=g, fill=AVISO)
    for f in range(FILAS):
        y = margen + f * paso + 50
        im.paste(Image.fromarray(PAL[mundo[:, f * ANCHO:(f + 1) * ANCHO]]), (20, y))

        def rotulo(x, s, c, caja=None):
            if f * ANCHO <= x < (f + 1) * ANCHO:
                if caja:
                    a = 20 + x - f * ANCHO
                    d.rectangle((a - 5, y + caja - 5, a + 32, y + caja + 27), outline=c, width=3)
                w = d.textlength(s, font=m)
                xx = max(20, min(20 + x - f * ANCHO + 14 - w / 2, ANCHO + 20 - w))
                d.text((xx, y - 36), s, font=m, fill=c)
        for x, i in n:
            rotulo(x, t["fin"] if i == len(n) - 1 else t["cab"] % i, (120, 230, 140) if i == len(n) - 1 else TINTA, 80)
        for x in dudosas:
            rotulo(x, t["piedra"], FLOJA, 56)
        rotulo(232 + 60, t["sale"], AVISO)
        if not f:
            d.rectangle((20 + 227, y + 83, 20 + 260, y + 108), outline=AVISO, width=3)
    y = margen + FILAS * paso + 26
    d.text((20, y), t["nota"], font=m, fill=FLOJA)
    y += 50
    for k, e in enumerate(F.enemigos(p)):
        x = 20 + k * 512
        im.paste(suelto(F.dibujo_de_tipo(e), 3, 16, 4), (x, y))
        d.text((x + 108, y), t["mueve"][e], font=fuente(25), fill=TINTA)
        d.text((x + 108, y + 32), t["pts"] % F.puntos(e), font=fuente(25), fill=AVISO)
    y += 86
    d.text((20, y), t["obj"], font=m, fill=FLOJA)
    y += 42
    for k, e in enumerate((7, 8, 9, 10)):
        x = 20 + (0, 440, 850, 1430)[k]
        im.paste(suelto(F.dibujo_de_tipo(e), 3, 16, 4), (x, y))
        d.text((x + 104, y + 16), t["tipos"][e], font=fuente(25), fill=TINTA)
    return im


def reducida(im, ruta, k=2):
    im.resize((im.width // k, im.height // k), Image.BOX).save(ruta, optimize=True)


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    cuales = sys.argv[2:]
    q = os.path.join(d, "dibujos")
    os.makedirs(q, exist_ok=True)
    for n, f in HOJAS.items():
        if not cuales or n in cuales:
            f().save(os.path.join(q, n + ".png"), optimize=True)
            print("  dibujos/" + n)
    T = Tomas(d, cuales)
    T.sale("pantalla_de_carga", pantalla_vram(portada()))
    if not cuales or set(cuales) & {"titulos", "menu", "menu_con_palanca", "definir_teclas", "planetas", "rotulo_de_fase", "salida_alfard", "salida_zorax"}:
        T.todas()
    for p in (1, 2, 3):
        n = F.NOMBRES[p].lower()
        if not cuales or "fondo_" + n in cuales:
            im = Image.fromarray(PAL[decorado(p)])
            im.save(os.path.join(d, "fondo_%s.png" % n), optimize=True)
            reducida(im, os.path.join(d, "fondo_%s_peq.png" % n))
            print("  fondo_" + n)
        for i in ("es", "en"):
            k = "mapa_fase%d%s" % (p, "_en" if i == "en" else "")
            if not cuales or k in cuales:
                im = mapa(p, i)
                im.save(os.path.join(d, k + ".png"), optimize=True)
                reducida(im, os.path.join(d, k + "_peq.png"))
                print("  %s %dx%d" % (k, im.width, im.height))


if __name__ == "__main__":
    main()
