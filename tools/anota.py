#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - una linea "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - una linea "0f1a texto" comenta la instruccion de esa direccion.
  - lo que queda sin comentar y lee o escribe una variable lleva su nombre (src/variables.txt); lo que va con IX o IY, el campo de su
    ficha (cada rutina usa la suya: tablas IX e IYS).
  - el numero que se carga en E antes de llamar a 0xD66D es un efecto: lleva su nombre.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario a mano al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"portada": 0x9C40, "traslado": 0xCE20, "sprites": 0x178E, "datos": 0x4000, "marco": 0x8A00, "juego": 0x9901}
COSA = {0: "su X en el planeta, parte baja", 1: "su X en el planeta, parte alta", 2: "su Y", 3: "lo que avanza en X", 4: "lo que avanza en Y",
        5: "0xFF: esta; 0: no", 6: "su tipo", 7: "la llama, corta o larga", 8: "su X en la pantalla; 0xFF, fuera", 9: "su dibujo, parte baja",
        0x0A: "su dibujo, parte alta", 0x0B: "su contador", 0x0C: "su otro contador", 0x0D: "su otro contador, parte alta", 0x0E: "hacia donde mira: 0, a la derecha",
        0x0F: "el numero de su ficha"}
TANQUE = dict(COSA)
TANQUE.update({0x0B: "su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae", 0x0C: "el paso de las orugas"})
MAPA = dict(COSA)
MAPA.update({0x0B: "el numero de cabina"})
OBJETO = dict(COSA)
CANAL = {0: "por donde va la forma del volumen", 1: "lo que le queda a la nota", 2: "por donde va el canal, parte baja", 3: "por donde va el canal, parte alta",
         4: "la forma del volumen", 5: "la forma del volumen", 6: "el registro del tono", 7: "el registro del volumen", 8: "hay efecto en el canal",
         9: "lo que le queda al paso del efecto", 0x0A: "por donde va el efecto", 0x0B: "por donde va el efecto"}
PUNTO = {0: "lo que avanza por el eje largo", 1: "lo que avanza por el eje corto", 2: "su X", 3: "su Y", 4: "la cuenta de la recta", 5: "el largo de la recta",
         6: "el paso recto", 7: "el paso recto", 8: "el paso en diagonal", 9: "el paso en diagonal", 0x0A: "las vueltas que espera antes de salir"}
CURSOR = {0: "su Y", 1: "su X", 2: "su dibujo", 3: "su color", 4: "la Y del que va detras", 5: "la X del que va detras"}
EFECTO = {0: "tono, parte baja (a 0xD75C)", 1: "tono, parte alta", 3: "el mezclador", 6: "el volumen del canal C", 7: "el volumen del canal B", 8: "el volumen del canal A"}
MARCA = {0: "los puntos o la inicial", 6: "la inicial", 7: "la segunda inicial", 8: "la tercera", 1: "el segundo digito", 2: "el tercero", 3: "el cuarto", 4: "el quinto"}
CLAVE = {0: "el color del objeto; el bit 7, ya puesta"}
FICHA = {0: "el color del cilindro: 0, sin cilindro; 1, gastado"}
SON = {1: "arranque, cabina y energia a puntos", 2: "recoger, elegir planeta y tiempo a puntos", 3: "dano", 4: "enemigo destruido e inicial puesta", 5: "disparo",
       6: "tropezon", 7: "bala enemiga y cambio de letra", 0x0B: "cortina", 0x0C: "cilindro puesto", 0x0D: "mover la marca"}
# quien usa IX e IY como que
IX = [(0x9D48, 0x9D6A, TANQUE), (0x9D6A, 0x9DAC, COSA), (0x9DAC, 0x9E20, MAPA), (0x9E48, 0x9E5E, COSA), (0x9E5F, 0x9FD1, TANQUE), (0x9FD1, 0xA5F5, COSA),
      (0xA5F5, 0xA7C0, COSA), (0xAA3A, 0xAB4F, COSA), (0xAC07, 0xAD17, COSA), (0xAD23, 0xAE0E, MAPA), (0xAE0E, 0xB09C, COSA), (0xB4D6, 0xB4F7, MAPA),
      (0xC9B7, 0xC9F9, COSA), (0xCA05, 0xCA33, FICHA), (0xCA33, 0xCA4A, MAPA), (0xCACC, 0xCADA, CLAVE), (0xCB2A, 0xCB68, COSA), (0xCC19, 0xCC24, CLAVE),
      (0xCC85, 0xCCC8, FICHA), (0xD051, 0xD13A, PUNTO)]
IYS = [(0x9FD1, 0xA060, TANQUE), (0xA21D, 0xA25B, TANQUE), (0xA355, 0xA37A, TANQUE), (0xA3C3, 0xA42A, TANQUE), (0xA441, 0xA4AF, COSA), (0xAA6D, 0xAA8D, COSA),
       (0xAC07, 0xAC9B, TANQUE), (0xACC3, 0xAD17, COSA), (0xAD23, 0xAE0E, TANQUE), (0xB06F, 0xB07F, FICHA), (0xB1B7, 0xB1DD, OBJETO), (0xB48A, 0xB4AA, OBJETO),
       (0xBEE4, 0xBF05, CURSOR), (0xBF28, 0xC0F0, CURSOR), (0xC2D4, 0xC2F3, CURSOR), (0xCB3C, 0xCB44, CLAVE), (0xCC15, 0xCC2D, FICHA), (0xCD64, 0xCD83, MARCA),
       (0xCDE0, 0xCE2D, MARCA), (0xCEAC, 0xCEB1, MARCA), (0xD6D1, 0xD74C, EFECTO), (0xD86D, 0xD895, CANAL), (0xD8D5, 0xD9E4, CANAL)]


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    p = os.path.join(S, n + ".mano")
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                raise SystemExit("%s: no es el principio de una instruccion: %s" % (nombre, ln))
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def campo(tabla, a, d):
    for x, y, t in tabla:
        if x <= a < y:
            return t.get(d)
    return None


def puertos(mod, a):
    """Lo que hacen los out y los in del VDP, y el paso de una ficha a la siguiente."""
    op, op2 = mod.b(a), mod.b(a, 1)
    i = mod.k[a]
    antes = [(mod.b(q), mod.b(q, 1)) for q in mod.ins[max(0, i - 4):i]]
    if (op, op2) == (0xD3, 0x99):
        n = 0
        for q in reversed(mod.ins[max(0, i - 9):i]):
            if (mod.b(q), mod.b(q, 1)) == (0xD3, 0x99):
                n += 1
            elif mod.b(q) in (0xF3, 0xFB) or (mod.b(q), mod.b(q, 1)) == (0xD3, 0x98):
                break
        lee = (0xE6, 0x3F) in antes
        return "al VDP, la direccion, parte baja" if n % 2 == 0 else "la parte alta: para %s" % ("leer" if lee else "escribir")
    if (op, op2) == (0xD3, 0x98):
        return "a la VRAM"
    if (op, op2) == (0xDB, 0x98):
        return "de la VRAM"
    if (op, op2) == (0xDB, 0x99):
        return "el estado del VDP: apaga su peticion"
    if op in (0xDD, 0xFD) and op2 == 0x19 and (0x11, 0x10) in [(mod.b(q), mod.b(q, 1)) for q in mod.ins[max(0, i - 40):i]]:
        return "la ficha siguiente"
    if op == 0x11 and op2 == 0x10 and mod.b(a, 2) == 0:
        return "16 bytes por ficha"
    return None


def nombres(m, mod, hechos, va):
    out = []
    for a in mod.ins:
        if a in hechos:
            continue
        n = mod.t.ilen(a)
        op, op2 = mod.b(a), mod.b(a, 1) if n > 1 else 0
        if op in (0xFD, 0xDD) and n >= 3 and op2 not in (0x21, 0x22, 0x2A):
            d = mod.b(a, 2)
            if op == 0xDD:
                c = campo(IX, a, d)
            else:
                c = campo(IYS, a, d)
            if c:
                out.append("C 0x%04x %s" % (a, c))
            continue
        c = puertos(mod, a)
        if c:
            out.append("C 0x%04x %s" % (a, c))
            continue
        if op == 0x1E and op2 in SON:
            i = mod.k[a]
            for q in mod.ins[i + 1:i + 5]:
                if mod.b(q) == 0xCD and mod.oper(q) == 0xD66D:
                    out.append("C 0x%04x efecto %d: %s" % (a, op2, SON[op2]))
                    break
            continue
        v = mod.oper(a)
        if v is None or op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4):
            continue
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if v in va:
            out.append("C 0x%04x %s%s" % (a, "guarda " if guarda else "", va[v]))
        elif v in mod.dentro and guarda:
            out.append("C 0x%04x escribe dentro de la instruccion de 0x%04X" % (a, mod.dentro[v]))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m in ORG:
        mod = Modulo(m)
        L = reparte(lee(m), mod, m)
        if m == "juego":
            L += reparte(lee("tablas"), mod, "tablas")
        L += nombres(m, mod, {int(x.split()[1], 16) for x in L if x[0] == "C"}, va)
        L += etiquetas(mod, L)
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
            nom = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in nom:
                            print("--", nom[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
            return
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
