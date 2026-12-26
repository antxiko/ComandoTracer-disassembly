#!/usr/bin/env python3
"""Pinta lo mismo que el juego, con los dibujos de la cinta.

Espejo lleva su propia VRAM y su propio bufer. El juego se ejecuta en tools/maquina.py y se para al empezar cada rutina que pinta; aqui se hace el
mismo trabajo transcrito a Python, con los datos leidos de la cinta (tools/formatos.py) y las variables del juego (donde esta cada cosa). Nada
se copia de la VRAM del emulador: solo sirve para comparar, en coteja().
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
from formatos import M, color  # noqa: E402
from maquina import L  # noqa: E402
from partida import Partida, PLANETA  # noqa: E402

ALTO, ANCHO = 96, 32
_FONDOS = {}


def bits(b):
    return np.unpackbits(np.frombuffer(bytes(b), dtype=np.uint8))


def fondo_en_puntos(p):
    """(40 lineas x 2048 puntos, 5 x 256 colores)"""
    if p not in _FONDOS:
        f = F.fondo(p)
        im = np.zeros((40, 2048), dtype=np.uint8)
        for y in range(5):
            for x in range(256):
                im[8 * y:8 * y + 8, 8 * x:8 * x + 8] = bits(f[y][x][0]).reshape(8, 8)
        _FONDOS[p] = im, np.array([[c for _d, c in r] for r in f], dtype=np.uint8)
    return _FONDOS[p]


def suelo_en_puntos(p):
    return bits(M.tira(F.SUELO[p], 64)).reshape(16, 32)


def sitio(h, l):
    """0xD327: fila y columna a direccion de VRAM."""
    return h << 8 | l << 3


def punto(x, y):
    """0xD354: direccion de VRAM y bit de un punto."""
    return (y & 0xF8) << 5 | (x & 0xF8) | (y & 7), 0x80 >> (x & 7)


class Vram:
    """Las rutinas de pintar, sobre una VRAM propia."""

    def __init__(self):
        self.v = bytearray(16384)

    def rellena(self, a, n, x):
        self.v[a & 0x3FFF:(a & 0x3FFF) + n] = bytes([x]) * n

    def copia(self, a, d):
        self.v[a & 0x3FFF:(a & 0x3FFF) + len(d)] = d

    def nombres(self):
        self.v[0x1800:0x1B00] = bytes(range(256)) * 3

    def colorea(self, a, attr):
        """0xD2EB"""
        self.rellena(a, 8, color(attr))

    def letra(self, a, ch, c):
        """0xD28C: ch, la letra; c, como se colorea."""
        a &= 0x3FFF
        self.copia(a, M.tira(0x57C0 + 8 * ch, 8))
        if c == 0xFF:
            return
        if c & 0x80:
            self.colorea(a + 0x2000, c & 0x7F)
        else:
            self.copia(a + 0x2000, M.tira(0xD2FF + 8 * c, 8))

    def texto(self, h, l, a, c):
        p = sitio(h, l)
        for ch in F.texto(a):
            self.letra(p, ord(ch), c)
            p += 8

    def dibujo(self, h, l, a, colores=True):
        """0xD3A3"""
        alto, ancho, lin, attr = F.dibujo(a)
        for y in range(alto):
            q = sitio(h + y // 8, l) + y % 8
            for x in range(ancho):
                self.v[q + 8 * x] = lin[y][x]
        if colores:
            for y, f in enumerate(attr):
                for x, c in enumerate(f):
                    self.colorea(0x2000 + sitio(h + y, l + x), c)

    def cifra(self, a, d):
        """0xB315: 14 lineas del tambor, siete en cada fila."""
        a &= 0x3FFF
        self.copia(a, M.tira(d, 7))
        self.copia(a + 0xFF, M.tira(d + 7, 7))

    def cambia_punto(self, x, y, enciende=False):
        a, b = punto(x, y)
        self.v[a] = self.v[a] | b if enciende else self.v[a] ^ b

    def marco(self, dib=None, col=None):
        """0xB967"""
        self.copia(0, dib or M.tira(0x8A00, 0x800))
        for i, c in enumerate(col or M.tira(0x9200, 0x100)):
            self.rellena(0x2000 + 8 * i, 8, c)

    def sprites_del_vdp(self):
        self.copia(0x3800, M.tira(0x9CB3, 64))

    def cielo(self, esc):
        """0xB9DC: un color por linea, tres filas."""
        for f in range(3):
            for x in range(26):
                self.copia(0x2000 + sitio(5 + f, 2 + x), M.tira(esc + 40 + 8 * f, 8))

    def llanura(self, esc):
        """0xB9C1: un color por fila."""
        for f in range(5):
            for x in range(26):
                self.colorea(0x2000 + sitio(13 + f, 2 + x), M.b(esc + 67 + f))

    def suelo(self, esc):
        """0xB943"""
        for f in range(2):
            for x in range(26):
                self.copia(0x2000 + sitio(18 + f, 2 + x), M.tira(esc + 74 + 8 * f, 8))


class Bufer:
    """El bufer de 0x7400: 96 lineas de 256 puntos."""

    def __init__(self):
        self.b = np.zeros((ALTO, 256), dtype=np.uint8)

    def fondo(self, p, donde):
        """0xB601: lo que se ve son las columnas 2 a 27."""
        im = fondo_en_puntos(p)[0]
        self.b[:40, 16:224] = np.take(im, (np.arange(208) + donde + 31) % 2048, axis=1)

    def llanura(self, esc, giro):
        """0xB5D3: un byte por linea, girado."""
        for y in range(40):
            x = M.b(esc + y)
            g = giro & 7
            x = (x >> g | x << (8 - g)) & 255
            self.b[40 + y, 16:224] = np.tile(bits([x]), 26)

    def suelo(self, p, donde):
        """0xB84C"""
        self.b[80:96, 8:248] = np.take(suelo_en_puntos(p), (np.arange(8, 248) - (donde & 31)) % 32, axis=1)

    def estrellas(self, xs, colores):
        """0xBA08: un punto por estrella, solo si la casilla es gris."""
        for i, x in enumerate(xs):
            col = (x >> 3) + 2
            if col < 32 and colores[i // 2][col] & 0xF0 == 0xE0:
                self.b[4 * i, x] = 1

    def sprite(self, x, y, a, ancho, alto):
        """Mascara y dibujo; X, a principio de byte: el dibujo ya viene corrido."""
        x, y = x & 0xF8, (y & 0xFE) - 64
        for i, (k, p) in enumerate(F.sprite(a, ancho, alto)):
            yy, w = y + i, 8 * ancho
            if 0 <= yy < ALTO:
                m, d = bits(k), bits(p)
                n = min(w, 256 - x)
                self.b[yy, x:x + n] = self.b[yy, x:x + n] & m[:n] | d[:n]

    def a_vram(self, v):
        """0xBAA3: doce filas de 26 casillas."""
        f = np.packbits(self.b, axis=1)
        for r in range(12):
            q = sitio(8 + r, 2)
            v[q:q + 208] = f[8 * r:8 * r + 8, 2:28].T.tobytes()


def colores_del_fondo(p, donde):
    """Los que hay en 0x8F00 para cada columna del bufer: 5 filas de 32."""
    c = fondo_en_puntos(p)[1]
    return np.take(c, ((donde - 1 >> 3) + 1 + np.arange(32)) % 256, axis=1)


class Espejo(Partida):
    """El juego, con todo lo que pinta repetido aqui."""

    def __init__(self, hz=50):
        super().__init__(hz)
        self.V, self.B = Vram(), Bufer()
        self.dib, self.col, self.giro, self.esc = None, None, 0, None
        self.G = {0xD1E7: self._rellena, 0xD1FE: self._copia, 0x005C: self._ldirvm, 0xD28C: self._letra, 0xD2EB: self._colorea, 0xB315: self._cifra,
                  0xB226: self._nieve, 0xB202: self._borra_linea, 0xBAA3: self._vuelca, 0xBAE9: self._vuelca_colores, 0xB967: self._marco, 0xB995: self._guarda_marco,
                  0xB9DC: self._cielo, 0xC062: self._mira, 0xC292: self._columna, 0xC2C1: self._elegido, 0xCB55: self._un_sprite, 0xCB80: self._ventanas,
                  0xD1CD: self._nombres, 0xD370: self._punto, 0xD3A3: self._dibujo, 0xD487: self._limpia, 0xB601: self._fondo, 0xB5D3: self._llanura,
                  0xBA08: self._estrellas, 0xA5F5: self._ficha, 0xA671: self._ficha24, 0xB84C: self._suelo, 0x9AE3: self._gira_izq, 0x9AE9: self._gira_der,
                  0xC1CD: self._escenario, 0xC974: self._cabina, 0xC988: self._sale_cabina}
        self.n = 0
        self.nieve = {}

    # ------------------------------------------------------------ el mecanismo
    def hasta_pc(self, *pcs, tope=400_000_000):
        if self.z.pc >= 0xFFF0 or not self.mem[0x9901]:            # el cargador
            return super().hasta_pc(*pcs, tope=tope)
        G, z, para = self.G, self.z, self.para
        for p in pcs:
            para[p] = 1
        for p in G:
            para[p] = 1
        try:
            while True:
                L.corre(tope)
                if self._parado.value != 1:
                    raise RuntimeError("no llega: pc=%04X" % z.pc)
                p = z.pc
                if p in G and (self._a8.value & 3) == 3:
                    G[p]()
                if p in pcs:
                    return p
        finally:
            for p in pcs:
                para[p] = 0
            for p in G:
                para[p] = 0

    def carga(self):
        super().carga()
        self.V.v[:] = bytes(self.vram)                       # la pantalla de carga: la pinta portada.asm, y se borra enseguida
        return self

    def guarda(self):
        return super().guarda(), bytes(self.V.v), self.B.b.copy(), self.dib, self.col, self.giro, self.esc

    def vuelve(self, f):
        super().vuelve(f[0])
        self.V.v[:], self.B.b[:] = f[1], f[2]
        self.dib, self.col, self.giro, self.esc = f[3:]
        return self

    def coteja(self):
        """Bytes distintos entre lo pintado aqui y la VRAM."""
        return sum(a != b for a, b in zip(self.V.v, bytes(self.vram))) if self.V.v != bytes(self.vram) else 0

    hl = property(lambda s: s.z.h << 8 | s.z.l)
    de = property(lambda s: s.z.d << 8 | s.z.e)
    bc = property(lambda s: s.z.b << 8 | s.z.c)

    # ------------------------------------------------------------ una por rutina
    def _de_la_cinta(self, a, n):
        if 0x9AF9 <= a < 0x9B53:                              # el escenario del planeta: se lee de donde vino
            a = self.esc + a - 0x9AF9
        return M.tira(a, n)

    def _rellena(self):
        self.V.rellena(self.hl, self.bc, self.z.a)

    def _copia(self):
        if self.hl != 0x8A00:
            self.V.copia(self.de, self._de_la_cinta(self.hl, self.bc))

    def _ldirvm(self):
        self.V.copia(self.de, M.tira(self.hl, self.bc))

    def _letra(self):
        self.V.letra(self.hl, self.z.a, self.z.c)

    def _colorea(self):
        self.V.colorea(self.hl, self.z.a)

    def _cifra(self):
        self.V.cifra(self.de, self.hl)

    def _nieve(self):
        """Los 72 bytes de una direccion al azar por debajo de 0x2000: la copia de la BIOS y los sprites."""
        d = bytes(self.nieve_en(self.hl + i) for i in range(72))
        for f in range(3):
            self.V.copia(self.de + 256 * f, d[24 * f:24 * f + 24])

    def nieve_en(self, a):
        if a < 16:
            return M.b(0xD558 + a)                            # el resto de la busqueda de RAM
        return self.rom[a] if a < 0x178E else M.b(a)

    def _borra_linea(self):
        for i in range(3):
            self.V.rellena(self.hl + 8 * i, 1, 0)

    def _vuelca(self):
        self.B.a_vram(self.V.v)

    def _vuelca_colores(self):
        c = colores_del_fondo(self.mem[PLANETA], self.w(0xBA94))
        for f in range(5):
            for x in range(26):
                self.V.rellena(0x2000 + sitio(8 + f, 2 + x), 8, int(c[f][4 + x]))

    def _marco(self):
        self.V.marco(self.dib, self.col)

    def _guarda_marco(self):
        self.dib, self.col = bytes(self.V.v[:0x800]), bytes(self.V.v[0x2007:0x2800:8])

    def _cielo(self):
        self.V.cielo(self.esc)

    def _mira(self):
        for i in range(4):
            self.V.copia(0x1B00 + 4 * i, bytes(self.mem[0xC325 + 16 * i:0xC329 + 16 * i]))

    def _columna(self):
        for i in range(15):
            self.V.rellena(self.hl + 32 * i, 1, 0)

    def _elegido(self):
        self.V.rellena(self.hl, self.z.b, 0xF4)

    def _un_sprite(self):
        self.V.copia(self.de, bytes([self.mem[self.z.ix + 2], self.mem[self.z.ix + 8]]))

    def _ventanas(self):
        a = punto(96, 88)[0]
        for i in range(6):
            self.V.rellena(a + 8 * i + 4, 4, 0)

    def _nombres(self):
        self.V.nombres()

    def _punto(self):
        self.V.cambia_punto(self.z.h, self.z.l, self.mem[0xD38C] == M.b(0xCF81))

    def _dibujo(self):
        self.V.dibujo(self.z.h, self.z.l, self.de, self.z.f & 1)

    def _limpia(self):
        if self.hl == 0x7400:
            self.B.b[:] = 0

    def _fondo(self):
        self.B.fondo(self.mem[PLANETA], self.w(0xBA94))

    def _llanura(self):
        self.B.llanura(F.CABINA if self.cab else self.esc, 0 if self.cab else self.giro)

    def _estrellas(self):
        m = self.mem
        # 0xBA45: en las columnas impares se corren, aqui antes de pintar
        xs = list(m[0xBA99:0xBAA3])
        v = m[0xA831] - 256 if m[0xA831] > 127 else m[0xA831]
        if m[0xBA94] & 1 and v >> 1:
            xs = [(x + (1 if v > 0 else -1)) & 255 for x in xs]
        self.B.estrellas(xs, colores_del_fondo(m[PLANETA], self.w(0xBA94)))

    def _ficha(self):
        m, i = self.mem, self.z.ix
        if not m[i + 5] or m[i + 8] == 0xFF:
            return
        n, x, y, a = m[i + 15], m[i + 8], m[i + 2], m[i + 9] | m[i + 10] << 8
        if n & 0x80:
            if not m[i + 11] & 0x80:
                self.B.sprite(x, y, a, 2, 4)
        elif n < 4:
            if n or m[0xB225] != 0xFF or m[0xA809] + 1 & 2:
                self.B.sprite(x, y, a, 1, 8)
        elif n < 7:
            self.B.sprite(x, y, a, 2, 8)
        elif n >= 13:
            self.B.sprite(x, y, a, 4, 24)

    def _ficha24(self):
        m, i = self.mem, self.z.ix
        if m[i + 15] == 7 and m[0xB225] == 0xFF and not m[0xA809] + 1 & 2 or m[i + 6] == 0 and m[0xA806]:
            return
        self.B.sprite(m[i + 8], m[i + 2], m[i + 9] | m[i + 10] << 8, 3, 16)

    def _suelo(self):
        self.B.suelo(self.mem[PLANETA], self.mem[0xBA98])

    def _gira_izq(self):
        self.giro += self._giro(-1)

    def _gira_der(self):
        self.giro += self._giro(1)

    def _giro(self, s):
        return s if self.z.b == 40 else 0                     # el bucle vuelve a pasar por la misma direccion: solo la primera

    cab = False

    def _escenario(self):
        self.esc, self.giro = self.hl, 0
        assert self.esc == F.ESCENARIO[self.mem[PLANETA]]

    def _cabina(self):
        """0xC974: la llanura con los colores de la cabina, y sus colores."""
        self.cab = True

    def _sale_cabina(self):
        self.cab = False


if __name__ == "__main__":
    import time
    g = Espejo()
    mal = []

    def mira(que):
        n = g.coteja()
        mal.append(n)
        dif = [i for i in range(16384) if g.V.v[i] != g.vram[i]]
        print("%-28s %d bytes distintos %s" % (que, n, ["%04X" % x for x in dif[:8]]), flush=True)
    g.hasta_titulos(), mira("titulos")
    g.hasta_menu(), mira("menu")
    g.a_jugar(), mira("planetas")
    g.elige(int(sys.argv[1]) if len(sys.argv) > 1 else 1), mira("primer cuadro")
    t = time.time()
    peor = 0
    for i in range(300):
        g.vuelta("DF" if i % 100 < 70 else "IA")
        n = g.coteja()
        if n and not peor:
            mira("vuelta %d" % i)
        peor = max(peor, n)
    print("300 vueltas, lo peor %d bytes, %.1f s" % (peor, time.time() - t))
