#!/usr/bin/env python3
"""Los GIF de Comando Tracer. Todo se juega con las teclas (tests/ruta.json y los guiones de aqui); cada cuadro lo pinta tools/pintor.py con los datos
de la cinta, y se compara con la VRAM: si algo no coincide, falla. En ninguno se toca la memoria.

Los cuadros llevan la duracion de verdad: el juego no espera a la pantalla, asi que cada vuelta dura lo que tarda el Z80, y se cuenta en ciclos.

Uso: escenas.py <carpeta> [nombre ...]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from PIL import Image  # noqa: E402
import formatos as F  # noqa: E402
from maquina import HZ  # noqa: E402
from pantalla import PALETA, pantalla_vram  # noqa: E402
from partida import (ACABADO, BUCLE, CABINA, COMPLETA, CORRE, ENERGIA, EXPLOTA, FIN, INICIAL, LETRAS, LISTA, MIRA, Partida, PLANETA, VIDAS,  # noqa: E402
                     lee_ruta)
from pintor import Espejo  # noqa: E402

Z = 2
NOMBRE = {15: "alfard_va_viene_botando", 16: "alfard_va_y_viene", 17: "alfard_da_botes", 18: "alfard_sube_ondulando", 11: "zorax_asoma",
          12: "zorax_cae", 13: "zorax_corre_y_salta", 14: "zorax_persigue", 19: "grisum_va_viene_botando", 20: "grisum_persigue", 21: "grisum_va_y_viene",
          22: "grisum_asoma"}


class Gif:
    def __init__(self):
        self.c, self.t = [], []

    def cuadro(self, g):
        mal = g.coteja()
        if mal:
            raise SystemExit("cuadro distinto: %d bytes, pc=%04X" % (mal, g.pc))
        Gif.cotejados = getattr(Gif, "cotejados", 0) + 1
        b = bytes(sum(pantalla_vram(g.V.v), []))
        if self.c and self.c[-1] == b:
            return
        self.c.append(b)
        self.t.append(g.ciclos)

    def guarda(self, ruta, fin, recorte=None):
        pal = [v for c in PALETA for v in c]
        ims = []
        for b in self.c:
            im = Image.frombytes("P", (256, 192), b)
            if recorte:
                im = im.crop(recorte)
            im = im.resize((im.width * Z, im.height * Z), Image.NEAREST)
            im.putpalette(pal)
            ims.append(im)
        cs = [round((t - self.t[0]) / HZ * 100) for t in self.t + [fin]]
        dur = [max(2, b - a) * 10 for a, b in zip(cs, cs[1:])]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, optimize=False, disposal=1)
        print("  %-34s %4d cuadros, %5.1f s, %d KB" % (os.path.basename(ruta), len(ims), sum(dur) / 1000, os.path.getsize(ruta) // 1024), flush=True)


def teclas_de(p):
    return [t for t, n in lee_ruta()[p]["teclas"] for _ in range(n)]


# ---------------------------------------------------------------- lo que pasa en cada vuelta de la partida
def apunta():
    """La partida entera sin pintar: [por planeta: [estado de cada vuelta]]."""
    g = Partida().hasta_menu().a_jugar()
    out = []
    for p in range(len(lee_ruta())):
        g.elige(lee_ruta()[p]["planeta"])
        m, lista = g.mem, []
        for t in teclas_de(p):
            q = g.vuelta(t)
            lista.append(dict(pc=q, vis={m[a + 6]: m[a + 8] for a in range(0xA96A, 0xA9BA, 16) if m[a + 5] and m[a + 8] != 0xFF}, energia=m[ENERGIA], ranura=m[0xB09C],
                              inv=m[0xB225], auto=m[0xB224], corre=m[CORRE], congelado=g.w(0xB313), lista=m[LISTA], completa=m[COMPLETA], explota=m[EXPLOTA],
                              cabina=m[0xCD00], faltan=len(g.faltan(m[0xCD00])), choque=m[0xD770]))
        out.append(lista)
        if p < 2:
            g.aprieta()
            g.hasta_pc(MIRA)
    return out


def ventanas(A):
    """[(nombre, planeta, desde, hasta)] sacadas de lo apuntado."""
    V = []
    for p, L in enumerate(A):
        n = F.NOMBRES[lee_ruta()[p]["planeta"]].lower()
        V.append(("fase%d_salida" % (p + 1), p, 0, 110))
        for t in F.enemigos(lee_ruta()[p]["planeta"]):
            # el tramo mas largo en que se ve, sin cabinas por medio
            mejor, ini = None, None
            for i, e in enumerate(L + [None]):
                if e and t in e["vis"] and e["pc"] == BUCLE:
                    ini = i if ini is None else ini
                elif ini is not None:
                    if mejor is None or i - ini > mejor[1] - mejor[0]:
                        mejor = (ini, i)
                    ini = None
            if mejor:
                V.append(("enemigo_" + NOMBRE[t], p, max(0, mejor[0] - 4), min(mejor[1] + 6, mejor[0] + 80)))
        # lo que se recoge, una vez cada cosa
        for que, cond in (("pow", lambda a, b: b["energia"] >= a["energia"] + 4), ("cilindro", lambda a, b: b["ranura"] != a["ranura"] and b["pc"] == BUCLE and a["pc"] == BUCLE),
                          ("invulnerable", lambda a, b: b["inv"] and not a["inv"]), ("disparo_continuo", lambda a, b: b["auto"] and not a["auto"]),
                          ("reloj_parado", lambda a, b: b["congelado"] > a["congelado"] and b["congelado"] > 700)):
            if any(v[0] == "objeto_" + que for v in V):
                continue
            for i in range(30, len(L) - 60):
                if cond(L[i - 1], L[i]) and all(e["pc"] == BUCLE for e in L[i - 12:i + 20]):
                    V.append(("objeto_" + que, p, i - 22, i + (55 if que in ("invulnerable", "disparo_continuo") else 25)))
                    break
        # cabinas
        entra = [i for i in range(1, len(L)) if L[i]["pc"] == CABINA and L[i - 1]["pc"] != CABINA]
        for i in entra:
            j = i
            while L[j]["pc"] == CABINA:
                j += 1
            if p == 0 and not any(v[0] == "cabina_a_medias" for v in V):
                V.append(("cabina_a_medias", p, i - 20, j + 12))
            if p == 0 and not L[i - 1]["corre"] and L[j]["corre"]:
                V.append(("cabina_completa_y_reloj", p, i - 12, j + 30))
            if L[i - 1]["lista"] == 0xFF and L[j]["lista"] != 0xFF:
                V.append(("fase%d_ultima_cabina" % (p + 1), p, i - 12, j + 40))
        V.append(("fase%d_despegue" % (p + 1), p, len(L) - 40, len(L)))
        del n
    return V


def foto(d, g, nombre, cuales):
    from pantalla import guarda
    if g.coteja():
        raise SystemExit(nombre + ": distinta")
    if not cuales or nombre in cuales:
        guarda(pantalla_vram(g.V.v), os.path.join(os.path.dirname(d), "imagenes", nombre + ".png"), 2)
        print("  " + nombre)
    return True


def ruta(d, cuales):
    V = ventanas(apunta())
    if cuales:
        V = [v for v in V if v[0] in cuales]
    g = Espejo().hasta_menu().a_jugar()
    n, fotos = len(lee_ruta()), {}
    for p in range(n):
        if p:
            foto(d, g, "planetas_quedan_%s" % ("dos" if p == 1 else "uno"), cuales)
        elegir = None
        if not cuales or "elige_%s" % F.NOMBRES[lee_ruta()[p]["planeta"]].lower() in cuales:
            elegir = Gif()
            elegir.cuadro(g)
        g.elige_hasta(lee_ruta()[p]["planeta"], 0xC1C2, (lambda h: elegir.cuadro(h)) if elegir else None)
        g.aprieta()
        if elegir:
            while g.hasta_pc(0xC2DB, 0xC26E, 0xC23F, 0xC221, BUCLE) != BUCLE:
                elegir.cuadro(g)
            elegir.cuadro(g)
            elegir.guarda(os.path.join(d, "elige_%s.gif" % F.NOMBRES[lee_ruta()[p]["planeta"]].lower()), g.ciclos + HZ)
        else:
            g.hasta_pc(BUCLE)
        abiertos = {}
        js = teclas_de(p)
        ultima = max([v[3] for v in V if v[1] == p] or [0])
        for i, t in enumerate(js):
            for v in V:
                if v[1] == p and v[2] == i:
                    abiertos[v[0]] = Gif()
            if i > ultima and p == n - 1:
                break
            q = g.vuelta(t)
            if q == CABINA and p == 0 and "cabina_por_dentro" not in fotos:
                fotos["cabina_por_dentro"] = foto(d, g, "cabina_por_dentro", cuales)
            if i == 1 and lee_ruta()[p]["planeta"] == 3:
                fotos["salida_grisum"] = foto(d, g, "salida_grisum", cuales)
            for v in V:
                if v[0] in abiertos and v[1] == p:
                    if q != ACABADO:
                        abiertos[v[0]].cuadro(g)
                    if i + 1 >= v[3] and "despegue" not in v[0]:
                        abiertos.pop(v[0]).guarda(os.path.join(d, v[0] + ".gif"), g.ciclos)
        if q != ACABADO:
            return
        k = "fase%d_despegue" % (p + 1)
        x = despegue(g, abiertos.get(k), p)
        if k in abiertos:
            abiertos[k].guarda(os.path.join(d, k + ".gif"), g.ciclos + HZ)
        print("planeta %d: %d puntos, %d cuadros cotejados" % (p + 1, g.puntos(), getattr(Gif, "cotejados", 0)), flush=True)
        if x == LETRAS:
            final(d, g, cuales)
            return


def despegue(g, gif, p):
    """De 0xCEFF a los planetas: el planeta, la energia y el tiempo a puntos, y el estallido."""
    g.aprieta()
    n = 0
    while True:
        q = g.hasta_pc(0xCF2C, 0xCFF0, 0xD018, 0xD04F, 0xC26E, MIRA, LETRAS)
        n += 1
        if gif is not None and (q != 0xD04F or n % 2 == 0):
            gif.cuadro(g)
        if q in (MIRA, LETRAS):
            return q


def final(d, g, cuales):
    """CONTINUARA y la tabla de las mejores marcas, con las iniciales."""
    g.hasta_pc(0xD266, 0xD253)
    foto(d, g, "continuara", cuales)
    records(d, g, cuales, "final_marcas")


def records(d, g, cuales, nombre):
    """Desde CONTINUARA o GAME OVER, con una tecla, a la tabla: escribe A, B, C."""
    from pantalla import guarda
    while True:
        q = g.hasta_pc(0xD266, INICIAL, 0xD253)
        if q == 0xD266:
            g.aprieta("F")
        elif q == 0xD253:
            g.aprieta()
        else:
            break
    g.aprieta()
    gif = Gif()
    gif.cuadro(g)
    k, puesta = 0, 0
    # B vuelve a la A pasando por la 0x5B y la Z: aqui, siempre hacia delante
    quiero = "ZXS"
    for v in range(600):
        letra = chr(g.mem[0xCEFB])
        if puesta < 3 and v % 3 == 0:
            g.aprieta("F" if letra == quiero[puesta] else "I" if ord(letra) > ord(quiero[puesta]) or letra == "A" else "D")
            if letra == quiero[puesta]:
                puesta += 1
        else:
            g.aprieta()
        q = g.hasta_pc(INICIAL, 0xCD3D)
        gif.cuadro(g)
        if q == 0xCD3D:
            break
    del k
    if not cuales or nombre in cuales:
        gif.guarda(os.path.join(d, nombre + ".gif"), g.ciclos + HZ)
    n = {"final_marcas": "marcas_tras_el_final", "marcas_iniciales": "marcas"}[nombre]
    guarda(pantalla_vram(g.V.v), os.path.join(os.path.dirname(d), "imagenes", n + ".png"), 2)


def perdida(d, cuales):
    """Se juega el principio de la partida y despues se deja quieto el tanque: tres vidas, GAME OVER y la tabla."""
    g = Espejo().hasta_menu().a_jugar()
    g.elige(lee_ruta()[0]["planeta"])
    js = teclas_de(0)
    ent = next(i for i in range(len(js)) if js[i] == "B")
    vidas, n, hasta, gif, hecho = g.mem[VIDAS], 0, None, Gif(), False
    while True:
        q = g.vuelta(js[n] if n < ent else "")
        n += 1
        if q == FIN:
            break
        if n > ent and not hecho:
            gif.cuadro(g)
            if hasta is None:
                gif.c, gif.t = gif.c[-20:], gif.t[-20:]
                if g.mem[VIDAS] != vidas:
                    hasta = n + 70
            elif n >= hasta:
                if not cuales or "pierde_vida" in cuales:
                    gif.guarda(os.path.join(d, "pierde_vida.gif"), g.ciclos)
                hecho = True
        vidas = g.mem[VIDAS]
    from pantalla import guarda
    g.hasta_pc(0xB41C)
    guarda(pantalla_vram(g.V.v), os.path.join(os.path.dirname(d), "imagenes", "game_over.png"), 2)
    print("game over en la vuelta %d, %d puntos, %d bytes distintos" % (n, g.puntos(), g.coteja()), flush=True)
    records(d, g, cuales, "marcas_iniciales")


def de_fabrica(d):
    """La tabla tal como viene: sin puntos no se entra, y se ve el dibujo que sale por la tercera inicial del noveno."""
    from pantalla import guarda
    g = Espejo().hasta_menu().a_jugar()
    g.elige(2)
    while g.vuelta() != FIN:
        pass
    while g.hasta_pc(0xD266, 0xCD3D, 0xD253) != 0xCD3D:
        g.aprieta("F" if g.pc == 0xD266 else "")
    g.hasta_pc(0xD253, 0xD266)
    assert g.coteja() == 0 and bytes(g.mem[0x66A8:0x66F9]) == F.M.tira(0x66A8, 81)
    guarda(pantalla_vram(g.V.v), os.path.join(os.path.dirname(d), "imagenes", "marcas_de_fabrica.png"), 2)


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    os.makedirs(os.path.join(os.path.dirname(d), "imagenes"), exist_ok=True)
    cuales = sys.argv[2:]
    if not cuales or set(cuales) & {"pierde_vida", "marcas_iniciales"}:
        perdida(d, cuales)
    if not cuales or "marcas_de_fabrica" in cuales:
        de_fabrica(d)
    if not cuales or set(cuales) - {"pierde_vida", "marcas_iniciales", "marcas_de_fabrica"}:
        ruta(d, cuales)
