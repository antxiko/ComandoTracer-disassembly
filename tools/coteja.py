#!/usr/bin/env python3
"""Lo que pinta tools/pintor.py con los datos de la cinta contra lo que deja en la VRAM el juego ejecutado. Cada funcion devuelve (pantallas, bytes
comparados, bytes distintos).

Uso: coteja.py            la portada, las pantallas fijas y la partida entera de tests/ruta.json, vuelta a vuelta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from imagenes import portada  # noqa: E402
from maquina import HZ, Maquina  # noqa: E402
from partida import ACABADO, INICIAL, LETRAS, MIRA, VIDAS, lee_ruta  # noqa: E402
from pintor import Espejo  # noqa: E402


def carga():
    g = Maquina().portada()
    a, b = bytes(portada()[:0x1B00]) + bytes(portada()[0x2000:0x3800]), bytes(g.vram[:0x1B00]) + bytes(g.vram[0x2000:0x3800])
    return 1, len(a), sum(x != y for x, y in zip(a, b))


def fijas():
    g, n, mal = Espejo().hasta_titulos(), 0, 0
    for paso in (lambda: None, g.hasta_menu, g.a_jugar):
        paso()
        n, mal = n + 1, mal + g.coteja()
    return n, 16384 * n, mal


def partida(cada=1, quiza=None):
    """La partida entera de la ruta, comparando todas las vueltas (o una de cada `cada`). Devuelve tambien como va acabando cada planeta."""
    g = Espejo().hasta_menu().a_jugar()
    n = mal = vueltas = 0
    fin = []
    t0 = g.ciclos
    for r in lee_ruta():
        g.elige(r["planeta"])
        q = None
        for t, k in r["teclas"]:
            for _ in range(k):
                q = g.vuelta(t)
                vueltas += 1
                if vueltas % cada == 0 and q != ACABADO:
                    n, mal = n + 1, mal + g.coteja()
        assert q == ACABADO
        fin.append(dict(planeta=r["planeta"], vueltas=sum(k for _t, k in r["teclas"]), puntos=g.puntos(), vidas=g.mem[VIDAS], reloj=g.reloj(), energia=g.mem[0xB3CF]))
        g.aprieta()
        while True:
            q = g.hasta_pc(0xD018, 0xD04F, 0xC26E, MIRA, LETRAS)
            n, mal = n + 1, mal + g.coteja()
            if q in (MIRA, LETRAS):
                break
        fin[-1]["puntos_al_despegar"] = g.puntos()
    fin.append(dict(segundos=(g.ciclos - t0) / HZ, acaba="%04X" % q))
    return n, 16384 * n, mal, vueltas, fin


if __name__ == "__main__":
    print("pantalla de carga:", carga())
    print("titulos, menu y planetas:", fijas())
    p = partida()
    print("partida: %d vueltas, %d pantallas, %d bytes comparados, %d distintos" % (p[3], p[0], p[1], p[2]))
    for f in p[4]:
        print("  ", f)
    print(INICIAL and "")
