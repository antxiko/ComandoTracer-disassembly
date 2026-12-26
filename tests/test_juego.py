"""Lo que solo se ve ejecutando el juego. Hace falta la BIOS de un MSX1 (MSX_BIOS); sin ella, fallan."""
import os
import random
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import carga_cinta  # noqa: E402
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import secretos as S  # noqa: E402
import sonidos  # noqa: E402
import z80run  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Partida  # noqa: E402


class Emulador(unittest.TestCase):
    def test_los_dos_z80_dan_lo_mismo(self):
        """El de C y el de Python (tools/z80run.py), con siete rutinas del juego y entradas al azar con semilla fija."""
        a, b, r = Partida().empieza(1), z80run.Z80(), random.Random(1988)
        a.z.iff = 0
        for d in (0xD45E, 0xD40A, 0xD335, 0xD354, 0xD183, 0xB4F7, 0xD327):
            for _ in range(60):
                hl, bc, de = r.randrange(65536), r.randrange(65536), r.randrange(1, 256)
                b.mem[:] = bytes(a.mem)
                b.hl, b.bc, b.de, b.a = hl, bc, de, hl & 255
                b.sp = a.z.sp - 2
                b.mem[b.sp], b.mem[b.sp + 1] = 0xF6, 0xFF
                a.llama(d, a=hl & 255, hl=hl, bc=bc, de=de)
                b.corre_hasta(d, 0xFFF6)
                z = a.z
                self.assertEqual((z.a, z.b, z.c, z.d, z.e, z.h, z.l), (b.a, b.b, b.c, b.d, b.e, b.h, b.l), hex(d))

    def test_la_carga_deja_cada_cosa_donde_dice_el_listado(self):
        g = Maquina().carga()
        for n, org in F.LISTADOS.items():
            with open(os.path.join(F.W, n + ".raw"), "rb") as f:
                d = f.read()
            dif = [org + i for i in range(len(d)) if g.mem[org + i] != d[i]]
            self.assertTrue(set(dif) <= set(range(0x4000, 0x4010)), n)        # la busqueda de RAM escribe ahi
        self.assertEqual(bytes(g.mem[0x10:0x178E]), bytes(g.rom[0x10:0x178E]))


class LaCinta(unittest.TestCase):
    def test_la_cinta_no_arranca_sola(self):
        """RUN"CAS:" en un MSX encendido desde cero, con la senal de tracer.tsx: el BLOAD de la linea 230 se queda esperando un fichero que no hay."""
        g, pasos, fin = carga_cinta.carga(os.path.join(RAIZ, "tracer.tsx"), 640)
        self.assertEqual(fin, "se acaba el tiempo")
        self.assertEqual(pasos[-1][4], 230)
        self.assertEqual(g.cinta()[1], 11)
        mal = [a for n, org in F.LISTADOS.items() for a in range(max(org, 0x4010), org + os.path.getsize(os.path.join(F.W, n + ".raw"))) if g.mem[a] != F.M.d[a]]
        self.assertEqual((min(mal), max(mal)), (0x8E20, 0x92FF))              # el marco, a medio tapar por la copia de la BIOS

    def test_con_el_cargador_de_256_bytes_si(self):
        """La misma cinta con el bloque del cargador rellenado con 0x1A hasta 256 bytes, solo en la prueba."""
        with open(os.path.join(RAIZ, "tracer.tsx"), "rb") as f:
            d = f.read()
        p = d.index(b"100 COLOR") - 17
        n = int.from_bytes(d[p + 1:p + 5], "little")
        self.assertEqual((d[p], n), (0x4B, 12 + 221))
        r = os.path.join(RAIZ, "work", "prueba", "rellena.tsx")
        os.makedirs(os.path.dirname(r), exist_ok=True)
        with open(r, "wb") as f:
            f.write(d[:p + 1] + (n + 35).to_bytes(4, "little") + d[p + 5:p + 5 + n] + b"\x1a" * 35 + d[p + 5 + n:])
        self.assertEqual(carga_cinta.carga(r, 640)[2], "el juego ha arrancado")


class Pantallas(unittest.TestCase):
    def test_pantalla_de_carga(self):
        self.assertEqual(coteja.carga(), (1, 13056, 0))

    def test_titulos_menu_y_planetas(self):
        self.assertEqual(coteja.fijas(), (3, 49152, 0))


class LaPartida(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.p = coteja.partida()

    def test_el_juego_se_acaba_solo_con_las_teclas(self):
        fin = self.p[4]
        self.assertEqual([f["planeta"] for f in fin[:-1]], [1, 2, 3])
        self.assertEqual(fin[-1]["acaba"], "CF54")                             # CONTINUARA ...

    def test_cada_vuelta_pintada_desde_la_cinta(self):
        self.assertGreater(self.p[0], 5000)
        self.assertEqual(self.p[2], 0)


class Secretos(unittest.TestCase):
    def test_el_reloj_espera_a_la_primera_cabina(self):
        self.assertEqual(S.reloj_quieto(), (200.0, 200.0, 0))

    def test_sin_tiempo_se_acaba_aunque_queden_vidas(self):
        r = S.reloj_a_cero()
        self.assertGreater(r["vidas_y_reloj_antes"][0], 0)
        self.assertLess(r["vidas_y_reloj_antes"][1], 1)

    def test_la_plataforma_echa_al_tanque(self):
        self.assertEqual(S.plataforma_no_deja()[:2], ((0xFF, 104), 0xFF))

    def test_la_primera_ficha_de_enemigo_no_dispara(self):
        d = S.la_primera_no_dispara()
        self.assertTrue(set(d) <= {9, 10, 11, 12} and len(d) == 4, d)

    def test_un_millon_de_puntos_es_cero(self):
        self.assertEqual(S.marcador_da_la_vuelta(), 0)

    def test_una_marca_estropea_la_musica_del_menu(self):
        a, b = S.musica_del_menu(), S.musica_del_menu("ABC")
        self.assertEqual(a[0], 0x676B)
        self.assertEqual(b[0] & 0xFF, b[2][80])
        self.assertNotEqual(a[0], b[0])
        self.assertNotEqual(a[1], b[1])

    def test_la_luz_de_mayusculas(self):
        c, fuera = S.luz()
        self.assertGreater(c, 10)
        self.assertEqual(fuera, 0)
        self.assertGreater(S.en_un_planeta()[1], 5)

    def test_con_el_joystick_se_juega(self):
        a, corre, salta, dispara = S.con_joystick()
        self.assertGreater(corre[0], a[0] + 100)
        self.assertLess(salta[1], corre[1] - 20)
        self.assertEqual((salta[2], dispara[2]), (0, 0xFF))

    def test_las_iniciales_tienen_plazo(self):
        k, marca = S.sin_poner_iniciales()
        self.assertEqual(k, 1500)
        self.assertEqual(marca[6:], b"   ")

    def test_lo_que_nadie_lee(self):
        for k, (leidos, _n) in S.lo_que_nadie_lee().items():
            self.assertEqual(leidos, 0, k)


class Sonidos(unittest.TestCase):
    def test_los_efectos_que_pide_el_juego(self):
        self.assertEqual(sorted(sonidos.pedidos()), sorted(sonidos.EFECTOS))

    def test_la_musica(self):
        self.assertEqual(len(sonidos.musica()), 662)


if __name__ == "__main__":
    unittest.main()
