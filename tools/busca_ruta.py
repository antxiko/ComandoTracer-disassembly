#!/usr/bin/env python3
"""Busca como acabar el juego entero solo con las teclas, sin tocar la memoria, y lo deja en tests/ruta.json, vuelta a vuelta.

El plan sale de leer el programa: el reloj no corre hasta que se completa la primera cabina (0xCAE0), asi que primero se meten el cilindro rojo y el
verde en todas, despues se juntan seis blancos y entonces se completan de una pasada. En cada momento hay una meta (un cilindro, una cabina o la
plataforma); para llegar a ella prueba jugadas de unas vueltas sobre el propio juego, se queda con la mejor, juega el principio y vuelve a probar.

Uso: busca_ruta.py [semilla] [fichero de salida] [sigue]     los planetas que ya esten en ese fichero se repiten y no se buscan;
      con "sigue", retoma el ultimo a medias
"""
import json
import os
import pickle
import random
import sys
import time

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import (ACABADO, BUCLE, CABINA, CLAVES, CORRE, DANO, ENERGIA, EXPLOTA, FIN, TANQUE, LETRAS, LISTA, MARCA, MIRA, NOMBRE, NUMERO,  # noqa: E402
                     Partida, PLANETA, VIDAS)

SALIDA = os.path.join(os.path.dirname(AQUI), "tests", "ruta.json")
SITIO, ULTIMA, ENCIMA, DELANTE = 0xA97A, 0xB09C, 0xB0A3, 0xB0A4
PUNTO = os.path.join(os.path.dirname(AQUI), "work", "ruta_a_medias.pkl")
ROJO, VERDE, BLANCO = 2, 4, 7
LARGO, PASO = 28, 4


def lejos(a, b):
    """De a a b por el camino corto, con signo."""
    return (b - a + 4096) % 8192 - 4096


class Buscador:
    def __init__(self, g, semilla):
        self.g, self.r, self.teclas, self.rumbo, self.t0, self.n = g, random.Random(semilla), [], "D", time.time(), 0

    # ------------------------------------------------------------ que hacer
    def meta(self):
        """('cilindro', color; 7, 8 y 10 con signo menos, los demas objetos), ('caza',), ('cabina', n), ('plataforma',) o ('ronda',)."""
        g = self.g
        cab = [(n, x) for n, x, t in g.cabinas() if t == 4]
        if g.mem[LISTA] < 0x80:
            return ("plataforma",)
        tengo = [c for c in g.fichas() if c > 1]
        falta = {n: g.faltan(n) for n, _x in cab}
        primera = any(len(f) > 1 for f in falta.values())
        # lo que admite cada cabina con lo que llevo
        def cabe(f):
            t, k = list(tengo), 0
            for c in f[:-1] if primera else f:
                if c not in t:
                    break
                t.remove(c)
                k += 1
            return k
        quiero = [c for f in falta.values() for c in (f[:-1] if primera else f)]
        for c in tengo:
            if c in quiero:
                quiero.remove(c)
        utiles = [(cabe(falta[n]), abs(lejos(g.heroe_x(), x)), n) for n, x in cab if cabe(falta[n])]
        lleno = len(tengo) >= 6 or not quiero
        if not primera and not g.mem[CORRE]:                   # sin reloj no hay prisa: antes de completar la primera, todos los blancos que quepan
            lleno = tengo.count(BLANCO) >= min(5, len([f for f in falta.values() if f]))
        if utiles and (lleno or min(d for _k, d, _n in utiles) < 200 and (primera or g.mem[CORRE])):
            if lleno:
                return ("cabina", min(utiles, key=lambda u: u[1])[2])
            return ("cabina", min((u for u in utiles if u[1] < 200), key=lambda u: u[1])[2])
        m = g.mem
        if m[SITIO + 5] and m[SITIO + 6] in (7, 8, 9, 10) and m[SITIO + 8] != 0xFF:
            if m[SITIO + 6] != 9:                              # todo da puntos, y deja el sitio libre para otro
                return ("cilindro", -m[SITIO + 6])
            # no mas de dos de sobra: que no eche fuera a las buenas
            if m[SITIO + 6] == 9 and m[SITIO + 0xC] in quiero and (len(tengo) < 6 or not utiles or not primera and not m[CORRE]):
                return ("cilindro", m[SITIO + 0xC])
        if m[SITIO + 5] and m[SITIO + 6] in range(11, 23) and m[SITIO + 8] != 0xFF:
            return ("caza",)                                   # los objetos solo salen en ese sitio: hay que desocuparlo
        return ("ronda",)

    def sobra(self, f):
        """El ultimo cilindro cogido no lo pide ninguna cabina."""
        ult = [c for c in f if c > 1][-1:]
        cab = [self.g.faltan(n) for n, _x, t in self.g.cabinas() if t == 4]
        primera = any(len(c) > 1 for c in cab)
        return bool(ult) and not primera and ult[0] != BLANCO

    def valor(self, meta, antes, vueltas):
        g, m = self.g, self.g.mem
        v = -150 * (antes["energia"] - m[ENERGIA] + m[DANO]) - (100000 if m[VIDAS] < antes["vidas"] or m[EXPLOTA] else 0)
        x, y = g.heroe_x(), m[TANQUE + 2]
        f = g.fichas()
        if f != antes["fichas"] and self.sobra(f):
            v -= 700                                           # coger uno que no hace falta echa fuera a otro que si
        if meta[0] == "cilindro":
            if g.puntos() >= antes["puntos"] + 350:
                return v + 5000 - 10 * vueltas
            if not (m[SITIO + 5] and m[SITIO + 6] == antes["tipo"] and m[SITIO] == antes["sx"]):
                return v - 800
            sx = m[SITIO] | m[SITIO + 1] << 8
            return v - 4 * abs(lejos(x, sx)) - abs(y - m[SITIO + 2])
        if meta[0] == "caza":
            sx = m[SITIO] | m[SITIO + 1] << 8
            if m[SITIO + 6] != antes["tipo"] or abs(lejos(sx, antes["sitio"])) > 300:
                return v + 3500 - 10 * vueltas
            return v - 2 * abs(lejos(x, sx)) - abs(y - m[SITIO + 2]) // 2
        if meta[0] == "cabina":
            cx = dict((n, q) for n, q, _t in g.cabinas())[meta[1]]
            d = abs(lejos(x, cx))
            vel = m[TANQUE + 3] - 256 if m[TANQUE + 3] > 127 else m[TANQUE + 3]
            if m[DELANTE] and d < 14 and abs(vel) < 12:
                return v + 5000 - 10 * vueltas
            return v - 3 * d - (60 if y < 120 and d < 60 else 0) - (abs(vel) * 3 if d < 24 else 0)
        if meta[0] == "plataforma":
            cx = [q for _n, q, t in g.cabinas() if t == 5][0]
            if m[ENCIMA]:
                return v + 5000 - 10 * vueltas
            return v - 3 * abs(lejos(x, cx))
        paso = lejos(antes["x"], x) * (1 if self.rumbo == "D" else -1)
        if m[SITIO + 6] != antes["tipo"]:                       # algo nuevo en el sitio de los objetos
            v += 60
        return v + 3 * paso

    def jugadas(self, meta):
        g, r = self.g, self.r
        if meta[0] == "ronda":
            ir = self.rumbo
        else:
            o = g.w(SITIO) if meta[0] in ("cilindro", "caza") else dict((n, q) for n, q, _t in g.cabinas())[meta[1]] if meta[0] == "cabina" else \
                [q for _n, q, t in g.cabinas() if t == 5][0]
            ir = "D" if lejos(g.heroe_x(), o) > 0 else "I"
        otro = "I" if ir == "D" else "D"
        js = [[(ir, LARGO)], [(ir + "A", 4), (ir, LARGO)], [(ir, 8), (ir + "A", 4), (ir, LARGO)], [(ir, 14), (ir + "A", 4), (ir, LARGO)],
              [(ir, 4), (ir + "A", 4), (ir, LARGO)]]
        if meta[0] != "ronda":
            js += [[("", LARGO)], [("A", 4), ("", LARGO)], [(otro, 4), ("", LARGO)], [(ir, 4), ("", LARGO)], [(ir, 8), ("", LARGO)],
                   [(ir + "A", 4), ("", LARGO)], [(otro + "A", 4), ("", LARGO)], [(ir, 12), (otro, 6), ("", LARGO)], [(ir, 6), (otro, 4), ("", LARGO)]]
        for _ in range(6 if meta[0] == "ronda" else 12):
            j = []
            for _k in range(3):
                j.append((r.choice((ir, ir, "", otro)) + r.choice(("", "", "A")), r.choice((2, 4, 6, 8, 12))))
            js.append(j + [("", LARGO)])
        return js

    # ------------------------------------------------------------ jugar
    def juega(self, teclas):
        self.teclas.append(teclas)
        return self.g.vuelta(teclas)

    def fuego(self, t, k):
        """Dispara un golpe cada dos vueltas."""
        return t + ("F" if k % 4 < 2 else "")

    def prueba(self, jugada, meta, antes):
        g, k = self.g, 0
        for t, n in jugada:
            for _ in range(n):
                p = g.vuelta(self.fuego(t, k + len(self.teclas)))
                k += 1
                if p != BUCLE:
                    return -200000
                if k % 2 == 0 and meta[0] in ("cilindro", "caza", "cabina", "plataforma"):
                    v = self.valor(meta, antes, k)
                    if v > 3000:
                        return v
                if k >= LARGO:
                    return self.valor(meta, antes, k)
        return self.valor(meta, antes, k)

    def avanza(self, meta):
        g, m = self.g, self.g.mem
        s = g.guarda()
        antes = dict(puntos=g.puntos(), sitio=g.w(SITIO), fichas=g.fichas(), energia=m[ENERGIA], vidas=m[VIDAS], ultima=m[ULTIMA], tipo=m[SITIO + 6], sx=m[SITIO], x=g.heroe_x())
        mejor = None
        for j in self.jugadas(meta):
            g.vuelve(s)
            v = self.prueba(j, meta, antes)
            if mejor is None or v > mejor[0]:
                mejor = (v, j)
        g.vuelve(s)
        k = 0
        for t, n in mejor[1]:
            for _ in range(n):
                self.juega(self.fuego(t, len(self.teclas)))
                k += 1
                if k == PASO or meta[0] == "cabina" and m[DELANTE] and self.quieto(meta[1]) or meta[0] == "plataforma" and m[ENCIMA]:
                    return mejor[0]
        return mejor[0]

    def quieto(self, n):
        g = self.g
        x = dict((a, q) for a, q, _t in g.cabinas())[n]
        return abs(lejos(g.heroe_x(), x)) < 14

    def planeta(self):
        """Hasta que se despega. Las teclas de las cabinas van aparte: [(vuelta en que se entra, ...)]."""
        g = self.g
        while True:
            self.n += 1
            if self.n % 100 == 0:                              # por si hay que seguir otro dia
                with open(PUNTO, "wb") as f:
                    pickle.dump((g.mem[PLANETA], self.teclas, self.r.getstate(), self.n), f)
            meta = self.meta()
            m = g.mem
            if meta[0] == "plataforma" and m[ENCIMA] and self.juega("B") == ACABADO:
                return
            if meta[0] == "cabina" and m[DELANTE] and self.quieto(meta[1]):
                p = self.juega("B")
                if p == CABINA:
                    n = m[NUMERO]
                    self.cabina()
                    print("  vuelta %5d: cabina %d, faltan %s, cilindros %s, energia %d, vidas %d, reloj %.0f%s, %d puntos, %.0f s" % (
                        len(self.teclas), n, [len(g.faltan(a)) for a, _x, t in g.cabinas() if t == 4], [c for c in g.fichas() if c > 1], m[ENERGIA],
                        m[VIDAS], g.reloj(), "" if m[CORRE] else " (parado)", g.puntos(), time.time() - self.t0), flush=True)
                    continue
            self.avanza(meta)
            if self.n % 100 == 0:
                print("  vuelta %5d: %s x %d, cilindros %s, energia %d, reloj %.0f, %.0f s" % (len(self.teclas), meta, g.heroe_x(), [c for c in g.fichas() if c > 1],
                                                                                  m[ENERGIA], g.reloj(), time.time() - self.t0), flush=True)

    def cabina(self, sobra=1):
        """Dentro: mete lo que quepa (dejando la ultima si aun hay cabinas a medias) y sale."""
        g, m = self.g, self.g.mem
        n = m[NUMERO]
        cab = [a for a, _x, t in g.cabinas() if t == 4]
        primera = any(len(g.faltan(a)) > 1 for a in cab)
        while True:
            f = g.faltan(n)
            cilindros = g.fichas()
            if f and f[0] in cilindros and not (primera and len(f) == 1):
                destino = cilindros.index(f[0])
            else:
                destino = 6
            if m[MARCA] != destino:
                t = "D" if (destino - m[MARCA]) % 7 <= 3 else "I"
            else:
                t = "F"
            p = self.juega(t)
            if p == BUCLE:
                return
            if t == "F" and destino == 6:
                p = self.juega("")
                while p == CABINA:
                    p = self.juega("")
                return
            p = self.juega("")


def cuenta(js):
    out = []
    for j in js:
        if out and out[-1][0] == j:
            out[-1][1] += 1
        else:
            out.append([j, 1])
    return out


if __name__ == "__main__":
    semilla = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    g = Partida().hasta_menu().a_jugar()
    if len(sys.argv) > 2:
        SALIDA = sys.argv[2]
    todo = []
    if os.path.exists(SALIDA):
        with open(SALIDA, encoding="utf-8") as f:
            todo = json.load(f)
    for planeta in (1, 2, 3):
        g.elige(planeta)
        if planeta <= len(todo):
            for t, n in todo[planeta - 1]["teclas"]:
                for _ in range(n):
                    g.vuelta(t)
            print("planeta %d, ya hecho: %d puntos" % (planeta, g.puntos()), flush=True)
            g.aprieta()
            if planeta < 3:
                g.hasta_pc(MIRA)
            continue
        print("planeta %d (%s)" % (planeta, NOMBRE[planeta]), flush=True)
        b = Buscador(g, semilla)
        if "sigue" in sys.argv and os.path.exists(PUNTO):
            with open(PUNTO, "rb") as f:
                p, js, azar, n = pickle.load(f)
            if p == planeta:
                for t in js:
                    b.juega(t)
                b.r.setstate(azar)
                b.n = n
        b.planeta()
        todo.append({"planeta": planeta, "teclas": cuenta(b.teclas)})
        with open(SALIDA, "w", encoding="utf-8", newline="\n") as f:
            json.dump(todo, f)
        print("planeta %d acabado en %d vueltas, %d puntos, %d vidas" % (planeta, len(b.teclas), g.puntos(), g.mem[VIDAS]), flush=True)
        if planeta < 3:
            g.aprieta()
            g.hasta_pc(MIRA)
