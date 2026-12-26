#!/usr/bin/env python3
"""Carga una cinta en un MSX1 encendido desde cero: BIOS, BASIC, RUN"CAS:" tecleado y la senal del TSX pulso a pulso. Solo para ver que pasa con
el bloque del cargador, que mide 221 bytes y no 256.

Uso: carga_cinta.py <cinta.tsx> [segundos]
"""
import ctypes
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import HZ, L, Maquina, _int  # noqa: E402

TECLAS = {}
for _f, _t in enumerate(("01234567", "89-=\\[];", "'`,./_ab", "cdefghij", "klmnopqr", "stuvwxyz")):
    for _b, _c in enumerate(_t):
        TECLAS[_c] = (_f, _b)
TECLAS["\r"] = (7, 7)
MAYUS = (6, 0)
CON_MAYUS = {'"': "'", ":": ";"}


def bloques(ruta):
    with open(ruta, "rb") as f:
        d = f.read()
    i, out = 10, []
    w = lambda a: d[a] | d[a + 1] << 8
    while i < len(d):
        t = d[i]
        if t == 0x4B:
            n = int.from_bytes(d[i + 1:i + 5], "little")
            out.append((w(i + 5), w(i + 7), w(i + 9), w(i + 11), w(i + 13), d[i + 17:i + 5 + n]))
            i += 5 + n
        elif t == 0x35:
            i += 21 + int.from_bytes(d[i + 17:i + 21], "little")
        elif t == 0x32:
            i += 3 + w(i + 1)
        elif t == 0x30:
            i += 2 + d[i + 1]
        else:
            raise SystemExit("bloque %02X" % t)
    return out


def flancos(bl):
    """[ciclo en que cambia la senal], y cuando empieza cada bloque."""
    k, t, out, ini = HZ / 3500000, float(HZ), [], []
    for pausa, pil, npil, cero, uno, datos in bl:
        ini.append(t)
        for _ in range(npil):
            t += pil * k
            out.append(int(t))
        for b in datos:
            for v in [0] + [b >> i & 1 for i in range(8)] + [1, 1]:
                for _ in range(4 if v else 2):
                    t += (uno if v else cero) * k
                    out.append(int(t))
        t += pausa / 1000 * HZ
    return out, ini


class Encendido(Maquina):
    def __init__(self, ruta):
        super().__init__()
        self.mem[:] = bytes(65536)
        self.vr[:] = bytes(8)
        self._a8.value = 0
        self.z.pc, self.z.sp, self.z.iff = 0, 0, 0
        self.bl = bloques(ruta)
        f, self.ini = flancos(self.bl)
        self._f = (ctypes.c_int64 * len(f))(*f)
        ctypes.POINTER(ctypes.c_int64).in_dll(L, "flancos").contents = ctypes.c_int64()
        ctypes.c_void_p.in_dll(L, "flancos").value = ctypes.addressof(self._f)
        for n, v in (("cinta_t", 0), ("cinta_desde", 0)):
            ctypes.c_int64.in_dll(L, n).value = v
        _int("en_flanco").value, _int("n_flancos").value = 0, len(f)

    def cuadros_mas(self, n):
        for _ in range(n):
            self.un_cuadro()

    def teclea(self, t):
        for c in t:
            k = [TECLAS[CON_MAYUS.get(c, c)]] + ([MAYUS] if c in CON_MAYUS else [])
            self.pulsa(*k)
            self.cuadros_mas(4)
            self.pulsa()
            self.cuadros_mas(4)

    def cinta(self):
        """Los segundos de cinta que han pasado y en que bloque va."""
        t = ctypes.c_int64.in_dll(L, "cinta_t").value
        e = _int("en_flanco").value
        ahora = self._f[min(e, len(self._f) - 1)]
        return ahora / HZ, max([i for i, a in enumerate(self.ini) if a <= ahora] or [0]), t

    def texto(self):
        """Lo que hay escrito en SCREEN 0 o 1."""
        n = self.w(0xF922)
        an = self.mem[0xF3B0]
        ancho = 32 if self.mem[0xFCAF] else 40
        del an
        return ["".join(chr(c) if 32 <= c < 127 else " " for c in self.vram[n + ancho * y:n + ancho * (y + 1)]).rstrip() for y in range(24)]


def carga(ruta, seg=330):
    g = Encendido(ruta)
    g.cuadros_mas(400)
    g.teclea('run"cas:"\r')
    pasos = []
    ult = None
    for i in range(int(seg * 50 / 10)):
        g.cuadros_mas(10)
        s, b, _t = g.cinta()
        modo = g.mem[0xFCAF]
        linea = g.w(0xF41C)
        e = (b, modo, linea)
        if e != ult:
            pasos.append((round(g.ciclos / HZ, 1), round(s, 1), b, modo, linea))
            ult = e
        if g.pc >= 0x9901 and g.pc < 0xDA33 and g.mem[0x9901] == 0xF3 and g._a8.value & 3 == 3:
            return g, pasos, "el juego ha arrancado"
        if modo in (0, 1) and any("rror" in x or "undefined" in x for x in g.texto()):
            return g, pasos, "error"
    return g, pasos, "se acaba el tiempo"


if __name__ == "__main__":
    g, pasos, fin = carga(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 330)
    for p in pasos:
        print("  a los %6.1f s, cinta %6.1f s, bloque %2d, SCREEN %d, linea %d" % p)
    print(fin, "pc=%04X" % g.pc)
    print("\n".join(x for x in g.texto() if x))
