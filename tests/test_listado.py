"""Lo que se puede comprobar con los listados y la cinta, sin ejecutar el juego. Solo la biblioteca de Python."""
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta as MC  # noqa: E402

M = F.M
MODS = ("portada", "traslado", "sprites", "datos", "marco", "juego")


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def asm(m):
    return lee("src", m + ".asm")


def instrucciones(m):
    """(direccion, texto, comentario) de cada linea de codigo."""
    r = []
    for ln in asm(m).splitlines():
        x = re.match(r"^\t(.*?)\s*;([0-9a-f]{4})\b\s*(;.*)?$", ln)
        if x and not re.match(r"def[bwm]\s", x.group(1)):
            r.append((int(x.group(2), 16), x.group(1), x.group(3) or ""))
    return r


def bloque(n):
    with open(os.path.join(RAIZ, "work", "cinta", "block%02d.raw" % n), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_sha_de_la_cinta(self):
        with open(os.path.join(RAIZ, "tracer.tsx"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), MC.SHA)

    def test_los_listados_rehacen_la_cinta(self):
        d = os.path.join(RAIZ, "work", "prueba")
        os.makedirs(d, exist_ok=True)
        pasmo = shutil.which("pasmo") or os.path.expanduser("~/AppData/Local/Programs/pasmo/pasmo.exe")
        for m in MODS:
            subprocess.run([pasmo, "--bin", os.path.join(RAIZ, "src", m + ".asm"), os.path.join(d, m + ".bin")], check=True, capture_output=True)
        self.assertEqual(hashlib.sha256(MC.monta(d)).hexdigest(), MC.SHA)

    def test_cabeceras(self):
        c = [struct.unpack("<HHH", bloque(n)[:6]) for n in (7, 9, 11, 13, 15)]
        self.assertEqual(c, [(0x9C40, 0xB7FE, 0xB740), (0x8E20, 0xCFA0, 0xCE20), (0xA5AE, 0xCD7D, 0xCE20), (0x8A00, 0x92FF, 0x8A00), (0x9901, 0xDA32, 0x9901)])

    def test_el_cargador_mide_221_bytes(self):
        """Un fichero ASCII de BASIC va en bloques de 256; este es el fallo de la cinta."""
        with open(os.path.join(RAIZ, "src", "cargador.bas"), "rb") as f:
            t = f.read()
        self.assertEqual(len(t), 221)
        self.assertEqual(t[-1], 0x1A)
        self.assertEqual(t[:-1].decode("ascii").split("\r")[:-1], [
            "100 COLOR 1,1,1", "110 SCREEN2", '180 BLOAD"CAS:",R', "182 CLEAR 200,&HF37F", '183 BLOAD"CAS:', "200 DEFUSR=52768!:A=USR(0)", '210 BLOAD"CAS:',
            "220 A=USR(0)", '225 BLOAD"CAS:', '230 BLOAD"CAS:', "235 FOR A=1 TO &H500:NEXT", "240 DEFUSR=&H9901:A=USR(0)"])

    def test_nombres_y_ano_de_la_cinta(self):
        b = json.loads(lee("src", "cinta.json"))["blocks"]
        self.assertEqual([x["id"] for x in b], [0x35] * 3 + [0x32] + [0x4B] * 12)
        self.assertEqual([bloque(n)[10:16] for n in (4, 6, 8, 10, 12, 14)], [b"TRACER", b"SCR$  ", b"TRACER", b"SPRITE", b"ARMARC", b"CODIGO"])


class Listado(unittest.TestCase):
    def test_medio_listado_comentado(self):
        i = instrucciones("juego")
        self.assertEqual(len(i), 6465)
        self.assertGreaterEqual(sum(1 for x in i if x[2]) / len(i), 0.5)

    def test_rutinas_llamadas_con_nombre(self):
        for m in MODS:
            self.assertEqual(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", asm(m), re.M), [], m)

    def test_ni_un_byte_sin_explicar(self):
        for m in MODS:
            self.assertNotIn("sin identificar", asm(m), m)

    def test_titulos_de_los_listados(self):
        for m in MODS:
            self.assertTrue(asm(m).splitlines()[1].startswith("; COMANDO TRACER - MSX (Dinamic) - "), m)
        self.assertEqual(sorted(n[:-4] for n in os.listdir(os.path.join(RAIZ, "src")) if n.endswith(".asm")), sorted(MODS))


class Datos(unittest.TestCase):
    def test_cabinas(self):
        c = {p: F.cabinas(p) for p in (1, 2, 3)}
        self.assertEqual({p: len(v) - 1 for p, v in c.items()}, {1: 6, 2: 8, 3: 10})
        self.assertEqual({p: v[1][0] for p, v in c.items()}, {1: 1024, 2: 768, 3: 768})
        self.assertLess(max(v[-1][0] for v in c.values()), 8192)

    def test_enemigos_y_puntos(self):
        self.assertEqual([F.enemigos(p) for p in (1, 2, 3)], [[15, 16, 17, 18], [11, 12, 13, 14], [19, 20, 21, 22]])
        self.assertEqual([F.puntos(t) for p in (1, 2, 3) for t in F.enemigos(p)], [10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120])

    def test_sprites(self):
        """La tabla de 0xA84A lleva 0x6C0D de mas y cae justo en los dibujos del tercer fichero."""
        self.assertEqual([F.dibujo_de_tipo(t) for t in (3, 4, 5, 6, 7, 22)], [0x244E, 0x1B4E, 0x1E4E, 0x214E, 0x251E, 0x3B9E])
        self.assertEqual(M.w(0xA7F6 + 10) + 96, 0x3F5E)

    def test_textos(self):
        t = F.texto
        self.assertEqual([t(a) for a in (0xD7E2, 0xD7F0, 0xD80A, 0xD81E, 0xD832, 0xD846)], [
            "COMANDO TRACER", "ESCRITO POR RICARDO PUERTO", "GRAFICOS: RAUL LOPEZ", "MUSICA:JAVIER CUBEDO", "@ ZEUS SOFTWARE 1988", "@ DINAMIC SOFT. 1988"])
        self.assertEqual([t(a) for a in (0xBCCF, 0xBCD8, 0xBCE2, 0xBCEB)], [" TECLADO", " JOYSTICK", " DEFINIR", " EMPEZAR"])
        self.assertEqual([t(a) for a in (0xC303, 0xC308, 0xC30E, 0xC314, 0xCF73, 0xB587)], ["ZORAX", "ALFARD", "GRISUM", "FASE 1", "CONTINUARA ...", " GAME  OVER "])
        self.assertEqual([t(0xBCF3 + 20 * i).rstrip(" .") for i in range(7)], ["IZQUIERDA", "DERECHA", "ARRIBA", "ABAJO", "DISPARO", "REINICIO", "PAUSA"])

    def test_la_novena_marca_pisa_la_partitura(self):
        """Nueve marcas de nueve bytes desde 0x66A8 acaban en 0x66F8, que es donde 0xD85A lee la partitura."""
        self.assertEqual(0x66A8 + 9 * 9 - 1, 0x66F8)
        self.assertEqual((M.b(0xD85A), M.w(0xD85B)), (0x21, 0x66F8))
        self.assertEqual((M.b(0xCDD0), M.w(0xCDD1), M.b(0xCDD3), M.w(0xCDD4)), (0x21, 0x66EF, 0x11, 0x66F8))

    def test_notas_que_no_pide_nadie(self):
        filas = [M.w(a) for a in range(0x66F8, 0x6730, 2)]
        self.assertFalse([a for a in filas if a in (0x67B3, 0x67D4, 0x6807, 0x6852, 0x6873, 0x68A6)])
        self.assertEqual(M.w(0x6730), 0xFFFF)

    def test_resto_de_otra_version(self):
        """0x71E0-0x7FFF es programa de otro montaje: trozos largos iguales a los del juego, en otras direcciones."""
        d = M.tira(0x71E0, 0xE20)
        a = d.find(bytes.fromhex("CD24C03A27D0E603CA12C0FE03C0"))         # 0xC004, con las teclas en 0xD027 y no en 0xD53B
        self.assertEqual(0xC000 + a, 0xC004)
        self.assertEqual(M.tira(0xC004, 4), bytes.fromhex("CD24C03A"))
        self.assertEqual(M.w(0xC008), 0xD53B)
        self.assertEqual(M.tira(0x7C40, 14)[:12].decode("ascii"), "ONTINUARA ..")


if __name__ == "__main__":
    unittest.main()
