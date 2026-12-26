#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan, en work/<listado>.raw
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

De donde sale cada listado:
  portada   0x9C40-0xB7FE   el primer BIN, entero, donde carga
  datos     0x4000-0x7FFF   lo primero del segundo BIN (carga en 0x8E20-0xCE1F); lo mueve la primera llamada a 0xCE20
  traslado  0xCE20-0xCFA0   lo ultimo del segundo BIN, donde carga: el programa que mueve los dos
  sprites   0x178E-0x3F5D   el tercer BIN (carga en 0xA5AE-0xCD7D); lo mueve la segunda llamada a 0xCE20, con la BIOS delante (0x0000-0x178D)
  marco     0x8A00-0x92FF   el cuarto BIN, entero, donde carga
  juego     0x9901-0xDA32   el quinto BIN, entero, donde carga
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "c1714b92d1c5c8034ff8a799469989478f7f4918b36ff40aed7131f3575c64ae"
# nombre en la cinta, carga, arranque, listados que lleva dentro y su tamano
FICHEROS = [(7, "SCR$  ", 0x9C40, 0xB740, [("portada", 0x1BBF)]), (9, "TRACER", 0x8E20, 0xCE20, [("datos", 0x4000), ("traslado", 0x181)]),
            (11, "SPRITE", 0xA5AE, 0xCE20, [("sprites", 0x27D0)]), (13, "ARMARC", 0x8A00, 0x8A00, [("marco", 0x900)]),
            (15, "CODIGO", 0x9901, 0x9901, [("juego", 0x4132)])]


def prepara():
    for n, _nom, carga, arr, trozos in FICHEROS:
        with open(os.path.join(W, "cinta", "block%02d.raw" % n), "rb") as f:
            d = f.read()
        tam = sum(t for _x, t in trozos)
        if d[:6] != struct.pack("<HHH", carga, carga + tam - 1, arr) or len(d) != tam + 6:
            raise SystemExit("bloque %d: la cabecera no es la esperada: %s" % (n, d[:6].hex()))
        p = 6
        for m, t in trozos:
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(d[p:p + t])
            p += t


def ficheros(d):
    """Los seis ficheros de la cinta: (tipo, nombre, contenido), desde la carpeta de lo ensamblado."""
    def lee(m):
        with open(os.path.join(d, m + ".bin"), "rb") as f:
            return f.read()
    with open(os.path.join(RAIZ, "src", "cargador.bas"), "rb") as f:
        out = [(0xEA, "TRACER", f.read())]
    for _n, nom, carga, arr, trozos in FICHEROS:
        x = b"".join(lee(m) for m, _t in trozos)
        out.append((0xD0, nom, struct.pack("<HHH", carga, carga + len(x) - 1, arr) + x))
    return out


def monta(d):
    datos = []
    for tipo, nom, cont in ficheros(d):
        datos += [bytes([tipo] * 10) + nom.encode(), cont]
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        out.append(b["id"])
        if b["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
