#!/usr/bin/env python3
"""Los datos de la cinta en las direcciones donde los usa el juego, y como se leen."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
LISTADOS = {"sprites": 0x178E, "datos": 0x4000, "marco": 0x8A00, "juego": 0x9901}


class Memoria:
    def __init__(self):
        self.d, self.hay = bytearray(65536), bytearray(65536)
        for n, org in LISTADOS.items():
            with open(os.path.join(W, n + ".raw"), "rb") as f:
                x = f.read()
            self.d[org:org + len(x)] = x
            self.hay[org:org + len(x)] = b"\1" * len(x)
        self.d[0x4000:0x4010] = self.d[0x9CF3:0x9D03]              # 0x990B: lo que machaca la busqueda de RAM

    def b(self, a):
        return self.d[a]

    def w(self, a):
        return self.d[a] | self.d[a + 1] << 8

    def tira(self, a, n):
        if not all(self.hay[a:a + n]):
            raise ValueError("%04X-%04X no viene en la cinta" % (a, a + n))
        return bytes(self.d[a:a + n])


M = Memoria()
SIN_BRILLO, CON_BRILLO = M.tira(0xD44A, 8), M.tira(0xD452, 8)
# el orden de las tablas del juego: 1, Alfard; 2, Zorax; 3, Grisum
SUELO = {1: 0x4040, 2: 0x4000, 3: 0x4080}
CASILLAS = {1: 0x43C0, 2: 0x40C0, 3: 0x46C0}
MAPA = {1: 0x4EC0, 2: 0x49C0, 3: 0x53C0}
ESCENARIO = {1: 0x9BAD, 2: 0x9B53, 3: 0x9C07}
CABINA = 0x9C69
NOMBRES = {1: "Alfard", 2: "Zorax", 3: "Grisum"}


def color(a):
    """0xD40A: un atributo del Spectrum en color del MSX."""
    t = CON_BRILLO if a & 0x40 else SIN_BRILLO
    return t[a & 7] << 4 | t[a >> 3 & 7]


def texto(a):
    """Un texto acaba en la letra que lleva el bit 7."""
    t = ""
    while True:
        c = M.b(a)
        t += chr(c & 127)
        a += 1
        if c & 128:
            return t


def dibujo(a):
    """0xD3A3: alto, ancho, las lineas y los atributos: (alto, ancho, [lineas], [filas de atributos])."""
    h, w = M.b(a), M.b(a + 1)
    a += 2
    return h, w, [M.tira(a + w * y, w) for y in range(h)], [M.tira(a + w * h + w * y, w) for y in range(h // 8)]


def sprite(a, ancho, alto):
    """Mascara y dibujo de un sprite: [(linea de mascaras, linea de dibujo)]; las lineas impares vienen de derecha a izquierda."""
    d, out = M.tira(a, 2 * ancho * alto), []
    for y in range(alto):
        f = d[2 * ancho * y:2 * ancho * (y + 1)]
        k, p = f[0::2], f[1::2]
        out.append((k[::-1], p[::-1]) if y & 1 else (k, p))
    return out


def fondo(planeta):
    """El fondo lejano entero: 256 columnas de 5 casillas: [(dibujo, color)] por filas."""
    c, m = CASILLAS[planeta], MAPA[planeta]
    out = []
    for f in range(5):
        fila = []
        for x in range(256):
            v = M.b(m + 5 * x + f)
            q = c + 12 * (v & 63)
            fila.append((M.tira(q, 8), color(M.b(q + 8 + (v >> 6)))))
        out.append(fila)
    return out


def cabinas(planeta):
    """Las cosas fijas que no dependen del azar: [(X, numero)]; la ultima es la nave."""
    paso, n = M.b(0xA7C0 + 2 * (planeta - 1)) // 16, M.b(0xA7C1 + 2 * (planeta - 1))
    return [(256 * paso * i, i) for i in range(n)]


def enemigos(planeta):
    """Los cuatro tipos de cada planeta, por la tabla de nacimientos."""
    tabla = {0xAEFD: 11, 0xAF10: 12, 0xAF3C: 13, 0xAF59: 14, 0xAFB4: 15, 0xAF81: 16, 0xAF73: 17, 0xAF9F: 18, 0xAFCA: 19, 0xAFD4: 20, 0xAFDB: 21, 0xAFED: 22}
    return [tabla[M.w({1: 0xABC6, 2: 0xABCE, 3: 0xABD6}[planeta] + 2 * i)] for i in range(4)]


def puntos(tipo):
    return M.b(0xAD17 + tipo - 11)


def dibujo_de_tipo(tipo, k=0):
    """0xA564: la direccion del dibujo de un tipo (3 a 22), corrido 2k puntos."""
    return M.w(0xA84A + 8 * (tipo - 3) + 2 * k) - 0x6C0D


def efecto(n):
    """[(volumen, tono, ruido, periodo)]"""
    a, out = M.w(0xD774 + 2 * n), []
    while M.b(a) != 0xFF:
        v = M.b(a)
        out.append((v >> 4, v >> 3 & 1, v >> 2 & 1, (v & 3) << 8 | M.b(a + 1)))
        a += 2
    return out


if __name__ == "__main__":
    for p in (1, 2, 3):
        print(NOMBRES[p], cabinas(p), enemigos(p), [puntos(t) for t in enemigos(p)])
    for a in (0xD7E2, 0xD7F0, 0xD80A, 0xD81E, 0xD832, 0xD846, 0xBCCE, 0xBCD7, 0xBCE1, 0xBCEA, 0xC303, 0xC308, 0xC30E, 0xC314, 0xCF73, 0xB587):
        print("%04X %r" % (a, texto(a)))
    sys.exit(0)
