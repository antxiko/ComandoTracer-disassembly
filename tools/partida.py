#!/usr/bin/env python3
"""Jugar a Comando Tracer con las teclas: titulos, menu, elegir planeta y, en el, una decision por vuelta del bucle (0x9971).

Las teclas, letras juntas: A arriba, B abajo, I izquierda, D derecha, F disparo, P pausa, X reinicio.
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

BUCLE, MENU, MIRA, CABINA, ACABADO, FIN, MARCAS, TITULOS = 0x9971, 0xBB74, 0xBF06, 0xCBB5, 0xCEFF, 0xB3F4, 0xCD30, 0xD266
LETRAS, INICIAL = 0xCF54, 0xCE51
TECLAS = {"A": "arriba", "B": "abajo", "I": "izquierda", "D": "derecha", "F": "disparo", "P": "pausa", "X": "reinicio"}
TANQUE, FIJAS, RANURAS, CLAVES = 0xA95A, 0x8000, 0xB09D, 0xCD12
ENERGIA, DANO, VIDAS, PLANETA, RELOJ, CORRE, EXPLOTA, CAMARA, LISTA = 0xB3CF, 0xB3CE, 0xB3F2, 0xC36A, 0xB30D, 0xB312, 0xA806, 0xA802, 0xCCFE
MARCA, NUMERO, COMPLETA = 0xCCFF, 0xCD00, 0xCD01
NOMBRE = {1: "alfard", 2: "zorax", 3: "grisum"}


class Partida(Maquina):
    def aprieta(self, teclas=""):
        self.pulsa(*(TECLAS.get(t, t) for t in teclas))

    def hasta_titulos(self):
        self.carga()
        self.hasta_pc(TITULOS)
        return self

    def hasta_menu(self):
        """Los titulos piden una tecla cualquiera (0xD262)."""
        self.hasta_titulos()
        self.aprieta("F")
        self.hasta_pc(0xBB2A)
        self.aprieta()
        self.hasta_pc(MENU)
        return self

    def a_jugar(self, palanca=False):
        """1 o 2 y despues 0; llega a la pantalla de los planetas con el punto de mira suelto."""
        if palanca:
            self.aprieta("2")
            self.hasta_pc(0xBBAD)
            self.aprieta()
            self.hasta_pc(MENU)
        self.aprieta("0")
        self.hasta_pc(0xBB93)
        self.aprieta()
        self.hasta_pc(MIRA)
        return self

    def mira(self):
        """Donde cae el centro del punto de mira: X, Y."""
        return self.mem[0xC326] + 8, self.mem[0xC325] + 8

    def elige(self, planeta, cada=None):
        self.elige_hasta(planeta, 0xC1C2, cada)
        self.aprieta()
        return self.hasta_pc(BUCLE)

    def elige_hasta(self, planeta, donde, cada=None):
        """Lleva el punto de mira al planeta con las teclas de lado y pulsa disparo. Se para en esa direccion."""
        x, y = {1: (188, 72), 2: (44, 68), 3: (124, 120)}[planeta]
        for _ in range(4000):
            mx, my = self.mira()
            vx, vy = (v - 256 if v > 127 else v for v in (self.mem[0xC359], self.mem[0xC35A]))
            t = ""
            # frena antes de llegar: pierde 1 por vuelta y avanza v/16
            for d, v, mas, menos in ((x - mx, vx, "D", "I"), (y - my, vy, "B", "A")):
                frenada = sum(k // 16 for k in range(abs(v))) * (1 if v > 0 else -1)
                if abs(d) > 3:
                    t += mas if d - frenada > 0 and v < 24 else menos if d - frenada < 0 and v > -24 else ""
            if abs(x - mx) <= 6 and abs(y - my) <= 6:
                t = "F"
            self.aprieta(t)
            p = self.hasta_pc(MIRA, donde)
            if cada:
                cada(self)
            if p == donde:
                return self
        raise RuntimeError("no llega al planeta")

    def empieza(self, planeta):
        self.hasta_menu()
        self.a_jugar()
        self.elige(planeta)
        return self

    def vuelta(self, teclas="", mira=()):
        """Una vuelta con esas teclas. Devuelve donde se ha parado: BUCLE, CABINA, ACABADO o FIN (o lo que se pida en mira). Al entrar en una
        cabina y al meter una ficha el juego espera a que se suelte la tecla (0xC8AE y 0xCC43): se suelta."""
        self.aprieta(teclas)
        while True:
            p = self.hasta_pc(BUCLE, CABINA, ACABADO, FIN, 0xC8AE, 0xCC43, *mira)
            if p not in (0xC8AE, 0xCC43):
                return p
            self.aprieta()

    # ---------------------------------------------------------------- lo que hay en la memoria
    def heroe_x(self):
        return self.w(TANQUE)

    def puntos(self):
        return int("".join(str(c) for c in self.mem[0xB57A:0xB580]))

    def reloj(self):
        """Lo que queda, en unidades; con decimales, lo que lleva girado."""
        u, d, c = self.mem[RELOJ:RELOJ + 3]
        return (c >> 4) * 100 + (d >> 4) * 10 + u / 16

    def fichas(self):
        return list(self.mem[RANURAS:RANURAS + 6])

    def cabinas(self):
        """[(numero, X, tipo)] de cabinas y nave."""
        out = []
        for i in range(32):
            a = FIJAS + 16 * i
            if self.mem[a + 5] == 0xFF and self.mem[a + 6] in (4, 5):
                out.append((self.mem[a + 0xB], self.w(a), self.mem[a + 6]))
        return out

    def faltan(self, n):
        """Los colores que le faltan a una cabina, por orden."""
        return [c for c in self.mem[CLAVES + 3 * n:CLAVES + 3 * n + 3] if not c & 0x80]


def lee_ruta():
    with open(os.environ.get("RUTA") or os.path.join(os.path.dirname(AQUI), "tests", "ruta.json"), encoding="utf-8") as f:
        return json.load(f)


if __name__ == "__main__":
    from maquina import HZ
    from pantalla import guarda
    d = os.path.join(os.path.dirname(AQUI), "work", "tmp")
    g = Partida().hasta_titulos()
    guarda(g.indices(), d + "/p0.png", 2)
    print("titulos", g.ciclos / HZ)
    g.hasta_menu()
    guarda(g.indices(), d + "/p1.png", 2)
    g.a_jugar()
    guarda(g.indices(), d + "/p2.png", 2)
    print("planetas", g.ciclos / HZ, g.mira())
    g.elige(1)
    guarda(g.indices(), d + "/p3.png", 2)
    print("bucle", g.ciclos / HZ, g.cabinas(), g.reloj(), g.mem[VIDAS], g.mem[ENERGIA])
    t = g.ciclos
    for i in range(60):
        g.vuelta("D")
    guarda(g.indices(), d + "/p4.png", 2)
    print("ciclos por vuelta", (g.ciclos - t) / 60, g.heroe_x())
