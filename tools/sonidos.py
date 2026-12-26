#!/usr/bin/env python3
"""Los sonidos de Comando Tracer, ejecutando las rutinas del juego y apuntando lo que escriben en el chip de sonido.

La musica se saca en el menu, donde la toca la interrupcion (0xD8DE), desde que empieza la partitura hasta que vuelve a empezar (0xD883). Los
efectos, pidiendolos con 0xD66D, como el juego. Solo los que el programa pide: el 8, el 9 y el 10 estan en la tabla, pero no los pide nadie.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
from formatos import M, efecto as datos_efecto  # noqa: E402
from maquina import HZ  # noqa: E402
from partida import Partida  # noqa: E402
from psg_sintesis import MUESTREO, a_mp3, sintetiza  # noqa: E402

CORTO = 0.25                                             # los MP3 mas cortos se alargan con silencio
EFECTOS = {1: "efecto_arranque", 2: "efecto_recoger", 3: "efecto_dano", 4: "efecto_enemigo_destruido", 5: "efecto_disparo", 6: "efecto_tropezon",
           7: "efecto_bala_enemiga", 11: "efecto_cortina", 12: "efecto_cilindro_puesto", 13: "efecto_mover_marca"}


def pedidos():
    """Los numeros de efecto que se piden en el programa: el ld e,n que hay antes de cada call o jp a 0xD66D."""
    out = {}
    a = 0x9901
    while a < 0xDA31:
        if M.b(a) in (0xCD, 0xC3, 0xC4) and M.w(a + 1) == 0xD66D:
            for k in range(2, 12):
                if M.b(a - k) == 0x1E and M.b(a - k + 1) < 14:
                    out.setdefault(M.b(a - k + 1), []).append(a)
                    break
            else:
                out.setdefault(None, []).append(a)
        a += 1
    return out


def musica():
    """[escrituras de cada interrupcion], una vuelta entera de la partitura."""
    g = Partida().hasta_titulos()
    g.aprieta("F")
    g.hasta_pc(0xD85A)
    g.aprieta()
    g.al_psg()
    out = []
    while True:
        p = g.un_cuadro(0xD883)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if p:
            return out


def efecto(n):
    """Suena solo, durante el juego: una interrupcion de cada dos avanza un paso."""
    g = Partida().empieza(1)
    g.llama(0xD649)
    g.mem[0xD76A:0xD770] = bytes([0x73, 0xD7]) * 3
    g.un_cuadro()
    g.al_psg()
    ini = [(r, g.psg[r]) for r in range(14)]
    g.z.b, g.z.c, g.z.iff = 1, 0, 2
    g.llama(0xD66D, de=n)
    out = [ini]
    # se queda en un bucle vacio: lo que suene es solo el efecto
    g.mem[0xF000:0xF002] = b"\x18\xfe"
    g.z.pc = 0xF000
    g.z.iff = 2
    vacias = 0
    while vacias < 4:
        g.un_cuadro()
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        vacias = vacias + 1 if all(g.mem[g.w(0xD76A + 2 * c)] == 0xFF for c in range(3)) else 0
    return out[:-2]


def larga(m):
    k = int(CORTO * MUESTREO) + 1
    return np.concatenate([m.astype(float), np.zeros(max(k - len(m), MUESTREO // 20))]).astype(np.int16)


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    p = pedidos()
    print("pedidos:", {k: ["%04X" % a for a in v] for k, v in sorted(p.items(), key=lambda e: str(e[0]))})
    c = musica()
    a_mp3(larga(sintetiza(c, 50)), os.path.join(d, "musica.mp3"))
    print("%-26s 0x66F8, %d cuadros, %.1f s" % ("musica", len(c), len(c) / 50))
    for n, nom in EFECTOS.items():
        c = efecto(n)
        w = larga(sintetiza(c, 50))
        a_mp3(w, os.path.join(d, nom + ".mp3"))
        print("%-26s 0x%04X, %d pasos, %.2f s, MP3 %.2f s, %d bytes" % (nom, M.w(0xD774 + 2 * n), len(datos_efecto(n)), 2 * len(datos_efecto(n)) / 50, len(w) / MUESTREO,
                                                                       os.path.getsize(os.path.join(d, nom + ".mp3"))))
