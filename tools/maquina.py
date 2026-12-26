#!/usr/bin/env python3
"""Comando Tracer ejecutado entero en un MSX1 pequeno escrito en C (tools/z80msx.c), que se compila solo la primera vez con gcc.

carga() hace lo mismo que el cargador en BASIC de la cinta: SCREEN 2, los cinco BLOAD, uno tras otro, y las tres
llamadas (dos a 52768, que es 0xCE20, y la del juego, a 0x9901). La BIOS es la ROM de un MSX1 europeo (variable MSX_BIOS). El tiempo son ciclos, a 3.579.545 por segundo, y cuadros de 313 lineas
(50 Hz) o de 262 (60 Hz).
"""
import ctypes
import os
import subprocess
import sys
import zlib

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

HZ = 3579545
# las siete teclas con que empieza el juego (0xBD7F) y las del menu: fila y bit
TECLA = {"arriba": (4, 6), "abajo": (2, 6), "izquierda": (4, 4), "derecha": (4, 5), "disparo": (8, 0), "reinicio": (7, 2), "pausa": (7, 4),
         "0": (0, 0), "1": (0, 1), "2": (0, 2), "3": (0, 3)}


class _Z(ctypes.Structure):
    _fields_ = [(n, ctypes.c_uint16) for n in ("pc", "sp", "ix", "iy")] + \
               [(n, ctypes.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


def bios():
    r = os.environ.get("MSX_BIOS") or "C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom"
    if not os.path.exists(r):
        raise SystemExit("falta la BIOS de un MSX1: pon su ruta en MSX_BIOS")
    with open(r, "rb") as f:
        return f.read()[:0x8000]


def bines():
    """Los cinco BIN de la cinta: (carga, arranque, datos)."""
    out = []
    for n in (7, 9, 11, 13, 15):
        with open(os.path.join(RAIZ, "work", "cinta", "block%02d.raw" % n), "rb") as f:
            d = f.read()
        out.append((d[0] | d[1] << 8, d[4] | d[5] << 8, d[6:]))
    return out


def _dll():
    c = os.path.join(AQUI, "z80msx.c")
    with open(c, "rb") as f:
        marca = "%08x" % zlib.crc32(f.read())                 # una por version: la de antes puede estar en uso
    o = os.path.join(RAIZ, "work", "z80msx_%s.%s" % (marca, "dll" if os.name == "nt" else "so"))
    if not os.path.exists(o):
        gcc = next((g for g in ("C:/msys64/mingw64/bin/gcc.exe",) if os.path.exists(g)), "gcc")
        env = dict(os.environ, PATH=os.path.dirname(gcc) + os.pathsep + os.environ["PATH"], TMP=os.path.dirname(o), TEMP=os.path.dirname(o))
        subprocess.run([gcc, "-O2", "-shared", "-static-libgcc", "-o", o, c], check=True, env=env)
    return ctypes.CDLL(o)


L = _dll()
L.corre.argtypes, L.corre.restype = [ctypes.c_int64], ctypes.c_int64


def _tira(n, tam, tipo=ctypes.c_uint8):
    return (tipo * tam).in_dll(L, n)


def _int(n, tipo=ctypes.c_int):
    return tipo.in_dll(L, n)


class Maquina:
    """Solo puede haber una a la vez: la memoria es la de la DLL."""

    def __init__(self, hz=50):
        L.prepara()
        self.hz = hz
        self.mem, self.rom, self.vram, self.vr = _tira("ram", 65536), _tira("rom", 32768), _tira("vram", 16384), _tira("vr", 8)
        self.psg, self.teclas, self.para = _tira("psg", 16), _tira("teclas", 16), _tira("para", 65536)
        self.fue, self.leida, self.escrita = _tira("fue", 65536), _tira("leida", 65536), _tira("escrita", 65536)
        self.cuadro, self.pintada = _tira("cuadro", 49152), _tira("pintada", 49152)
        self._esc = _tira("escrito", 1 << 20, ctypes.c_int64)
        self._npsg, self._reloj, self._a8 = _int("n_psg"), _int("reloj", ctypes.c_int64), _int("a8", ctypes.c_uint8)
        self._ref, self._mal, self._parado = _int("refresco"), _int("desconocida"), _int("parado")
        self._lin, self._tlin, self._ncua, self._pcua = _int("linea"), _int("t_linea", ctypes.c_int64), _int("n_cuadros"), _int("para_en_cuadro")
        self._pal = _int("palanca", ctypes.c_uint8)
        self.z = _Z.in_dll(L, "z")
        for t in (self.mem, self.vram, self.vr, self.psg, self.para, self.fue, self.leida, self.escrita, self.z, self.cuadro, self.pintada):
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        self.rom[:] = bios()
        _int("lineas").value = 313 if hz == 50 else 262
        self._a8.value, self._npsg.value, self._reloj.value, self._ref.value, self._mal.value = 0xF0, 0, 0, 0, -1
        _int("sin_ram0").value = 0
        self._lin.value, self._tlin.value, self._ncua.value, self._pcua.value, self._pal.value = 0, 0, 0, 0, 0xFF
        L.mete(bytes(16))
        self.pulsa()
        # la memoria del sistema como la deja la BIOS al arrancar, hasta donde hace falta, y COLOR 15,1,1
        self.mem[0xF380:0xF410] = self.rom[0x7F27:0x7F27 + 0x90]
        self.mem[0xFD9A:0xFFCA] = bytes([0xC9]) * (0xFFCA - 0xFD9A)
        self.mem[0xF3E9:0xF3EC] = bytes([15, 1, 1])
        self.mem[0xF3DF:0xF3E7] = bytes([0x00, 0xE0, 0, 0, 0, 0, 0, 0xF1])
        self.vr[1] = 0xE0
        self.z.sp = 0xF2A0                      # el CLEAR 200,&HF37F deja la pila del BASIC cerca del final de la memoria

    ciclos = property(lambda s: s._reloj.value)
    cuadros = property(lambda s: s._ncua.value)
    pc = property(lambda s: s.z.pc)

    def _corre(self, tope):
        L.corre(tope)
        if not self._parado.value:
            raise RuntimeError("no llega: pc=%04X, opcode sin hacer %X" % (self.z.pc, self._mal.value & 0xFFFFF))

    def hasta_pc(self, *pcs, tope=400_000_000):
        """Hasta que toque ejecutar una de esas direcciones; si ya esta en ella, hasta la proxima vez."""
        for p in pcs:
            self.para[p] = 1
        try:
            self._corre(tope)
        finally:
            for p in pcs:
                self.para[p] = 0
        return self.z.pc

    def un_cuadro(self, *pcs):
        """Hasta que el haz acabe la imagen siguiente. Con direcciones, tambien se para en ellas: devuelve la que sea, o None si es el cuadro."""
        for p in pcs:
            self.para[p] = 1
        self._pcua.value = 1
        try:
            self._corre(2_000_000)
        finally:
            self._pcua.value = 0
            for p in pcs:
                self.para[p] = 0
        return self.z.pc if self._parado.value == 1 else None

    def llama(self, d, a=None, bc=None, de=None, hl=None, ix=None):
        """call d con esos registros, hasta que vuelve."""
        z, pc = self.z, self.z.pc
        if a is not None:
            z.a = a
        for r, v in (("bc", bc), ("de", de), ("hl", hl)):
            if v is not None:
                setattr(z, r[0], v >> 8), setattr(z, r[1], v & 255)
        if ix is not None:
            z.ix = ix
        z.sp -= 2
        self.mem[z.sp], self.mem[z.sp + 1] = 0xF6, 0xFF
        z.pc = d
        self.hasta_pc(0xFFF6)
        z.pc = pc

    def pon(self, a, datos):
        self.mem[a:a + len(datos)] = bytes(datos)

    def portada(self):
        a, r, d = bines()[0]
        self.pon(a, d)
        self.llama(r)
        return self

    def carga(self):
        """La cinta entera, hasta el primer paso del juego (0x9901)."""
        self.portada()
        b = bines()
        for i in (1, 2):                              # 200 y 220: A=USR(0) despues de cada uno
            self.pon(b[i][0], b[i][2])
            self.llama(b[1][1])
        self.pon(b[3][0], b[3][2])
        self.pon(b[4][0], b[4][2])
        self.z.sp -= 2
        self.z.pc = b[4][1]
        for t in (self.fue, self.leida, self.escrita):                 # lo que ha hecho el cargador no cuenta
            ctypes.memset(ctypes.addressof(t), 0, ctypes.sizeof(t))
        return self

    def guarda(self):
        o = ctypes.create_string_buffer(16)
        L.saca(o)
        return (bytes(self.mem), bytes(self.vram), bytes(self.vr), bytes(self.psg), bytes(self.z), o.raw, self.ciclos, self._ref.value, self._a8.value,
                self._lin.value, self._tlin.value, self._ncua.value, bytes(self.pintada), bytes(self.cuadro), bytes(self.teclas))

    def vuelve(self, f):
        self.mem[:], self.vram[:], self.vr[:], self.psg[:] = f[:4]
        ctypes.memmove(ctypes.addressof(self.z), f[4], len(f[4]))
        L.mete(f[5])
        self._reloj.value, self._ref.value, self._a8.value, self._lin.value, self._tlin.value, self._ncua.value = f[6:12]
        self.pintada[:], self.cuadro[:], self.teclas[:] = f[12], f[13], f[14]
        self._npsg.value, self._mal.value = 0, -1
        return self

    def pulsa(self, *teclas):
        self.teclas[:] = bytes([0xFF]) * 16
        for t in teclas:
            f, b = TECLA[t] if isinstance(t, str) else t
            self.teclas[f] &= ~(1 << b) & 0xFF

    def palanca(self, v=0xFF):
        """El puerto 1, a cero lo que este apretado: bits 0 a 3, arriba, abajo, izquierda y derecha; 4 y 5, los botones."""
        self._pal.value = v

    def al_psg(self, vacia=True):
        """[(ciclo, registro, valor)] desde la ultima vez. El registro 255 es la luz de mayusculas: el bit 6 del valor, 0 encendida."""
        v = [(x >> 16, x >> 8 & 255, x & 255) for x in self._esc[:self._npsg.value]]
        if vacia:
            self._npsg.value = 0
        return v

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def indices(self):
        """La pantalla, desde la VRAM y los registros del VDP, en colores del MSX."""
        import pantalla
        return pantalla.pantalla_vram(self.vram, self.vr[7] & 15)

    def lo_que_se_ve(self):
        """La ultima imagen que ha pintado el haz."""
        b = bytes(self.cuadro)
        return [list(b[y * 256:y * 256 + 256]) for y in range(192)]


if __name__ == "__main__":
    g = Maquina().carga()
    print("cargado, pc=%04X sp=%04X a los %.2f s" % (g.pc, g.z.sp, g.ciclos / HZ))
    for org, n in ((0x178E, "sprites"), (0x4000, "datos"), (0x8A00, "marco"), (0x9901, "juego")):
        with open(os.path.join(RAIZ, "work", n + ".raw"), "rb") as f:
            d = f.read()
        print("  %-8s %d bytes distintos de %d" % (n, sum(x != y for x, y in zip(d, g.mem[org:org + len(d)])), len(d)))
