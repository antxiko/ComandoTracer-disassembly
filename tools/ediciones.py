#!/usr/bin/env python3
"""Compara esta cinta con las otras copias del juego que haya en una carpeta (.cas, .tsx, .rom y .dsk). Solo lee.

Uso: ediciones.py <carpeta> [filtro]
"""
import os
import re
import struct
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import bines  # noqa: E402

CAS = bytes.fromhex("1FA6DEBACC137D74")


def bloques(ruta):
    """Los contenidos de los bloques de una cinta."""
    with open(ruta, "rb") as f:
        d = f.read()
    if ruta.lower().endswith(".cas"):
        p = [m.start() for m in re.finditer(re.escape(CAS), d)] + [len(d)]
        return [d[a + 8:b] for a, b in zip(p, p[1:])]
    from carga_cinta import bloques as tsx
    return [b[5] for b in tsx(ruta)]


def tramos(dif, junta=8):
    t = []
    for a in dif:
        if t and a - t[-1][1] <= junta:
            t[-1][1] = a
        else:
            t.append([a, a])
    return t


def compara(ruta):
    B = bines()
    d = bloques(ruta)
    print("   bloques:", [len(x) for x in d])
    for x in d:
        if b"BLOAD" in x.upper() or b"RUN" in x.upper() and len(x) < 600:
            print("   cargador, %d bytes: %s" % (len(x), x.replace(b"\x1a", b"").replace(b"\0", b"").decode("latin-1").replace("\r\n", " / ").replace("\r", " / ")[:400]))
    for i, (org, arr, v) in enumerate(B):
        mejor = None
        for x in d:
            if len(x) < 300:
                continue
            a, b, c = struct.unpack("<HHH", x[:6])
            y = x[6:6 + b - a + 1]
            if a <= org <= b:
                dif = [org + k for k in range(min(len(v), len(y) - (org - a))) if v[k] != y[org - a + k]]
                if mejor is None or len(dif) < len(mejor[0]):
                    mejor = dif, a, b, c, len(y)
        if mejor is None:
            print("   fichero %d (%04X): no esta" % (i + 1, org))
        else:
            dif, a, b, c, n = mejor
            print("   fichero %d (%04X): %s; carga %04X-%04X, arranca %04X" % (i + 1, org, "igual" if not dif and n >= len(v) else "%d bytes distintos de %d: %s" % (
                len(dif), min(n, len(v)), " ".join("%04X-%04X" % tuple(t) for t in tramos(dif)[:12])), a, b, c))


def main():
    d, f = sys.argv[1], (sys.argv[2] if len(sys.argv) > 2 else "comando tracer|last commando").lower()
    for raiz, _c, fs in os.walk(d):
        for n in sorted(fs):
            if not re.search(f, n.lower()):
                continue
            ruta = os.path.join(raiz, n)
            print("== " + n)
            if n.lower().endswith((".cas", ".tsx")):
                compara(ruta)
            else:
                with open(ruta, "rb") as fi:
                    v = fi.read()
                for i, (org, _a, x) in enumerate(bines()):
                    trozos = [x[k:k + 64] for k in range(0, len(x) - 63, 64) if len(set(x[k:k + 64])) > 4]
                    print("   fichero %d: %d de %d trozos de 64 bytes estan dentro" % (i + 1, sum(t in v for t in trozos), len(trozos)))
                for m in re.finditer(rb"[ -~]{12,}", v):
                    if any(w in m.group() for w in (b"SOFT", b"198", b"COMMANDO", b"Commando")):
                        print("     %06X %s" % (m.start(), m.group()[:90].decode()))


if __name__ == "__main__":
    main()
