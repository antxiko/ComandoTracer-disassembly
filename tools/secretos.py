#!/usr/bin/env python3
"""Los secretos y los fallos del juego, ejecutados. Cada funcion juega con las teclas y devuelve lo que mide; donde se escribe en la memoria, se dice.

Uso: secretos.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import (ACABADO, BUCLE, CABINA, CORRE, ENERGIA, FIN, INICIAL, LISTA, MENU, Partida, VIDAS, lee_ruta)  # noqa: E402


def teclas_de(p):
    return [t for t, n in lee_ruta()[p]["teclas"] for _ in range(n)]


def notas(g, cuadros=60):
    """Lo que escribe la musica en el chip durante unos cuadros."""
    g.al_psg()
    out = []
    for _ in range(cuadros):
        g.un_cuadro()
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    return out


def musica_del_menu(iniciales=None):
    """Las notas del menu nada mas empezar; con iniciales, despues de una partida que entra en la tabla. Devuelve (puntero del primer canal, notas)."""
    g = Partida().hasta_titulos()
    if iniciales is None:
        g.aprieta("F")
        g.hasta_pc(0xD85A)
        g.aprieta()
        return g.w(0x66F8), notas(g)
    g.aprieta("F")
    g.hasta_pc(0xBB2A)
    g.aprieta()
    g.hasta_pc(MENU)
    g.a_jugar()
    g.elige(lee_ruta()[0]["planeta"])
    js = teclas_de(0)
    ent = js.index("B")
    n = 0
    while g.vuelta(js[n] if n < ent else "") != FIN:
        n += 1
    while True:
        q = g.hasta_pc(0xD266, INICIAL, 0xD253)
        if q == INICIAL:
            break
        g.aprieta("F" if q == 0xD266 else "")
    g.aprieta()
    k = 0
    for v in range(1500):
        letra = chr(g.mem[0xCEFB])
        if v % 3 == 0 and k < 3:
            g.aprieta("F" if letra == iniciales[k] else "D")
            k += letra == iniciales[k]
        else:
            g.aprieta()
        if g.hasta_pc(INICIAL, 0xCD3D) == 0xCD3D:
            break
    g.aprieta()
    while True:
        q = g.hasta_pc(0xD266, 0xD85A, 0xD253)
        if q == 0xD85A:
            break
        g.aprieta("F" if q == 0xD266 else "")
    g.aprieta()
    return g.w(0x66F8), notas(g), bytes(g.mem[0x66A8:0x66F9])


def reloj_quieto(vueltas=1500):
    """Sin completar ninguna cabina el reloj no baja."""
    g = Partida().empieza(1)
    a = g.reloj()
    for _ in range(vueltas):
        if g.vuelta() != BUCLE:
            raise RuntimeError
    return a, g.reloj(), g.mem[CORRE]


def reloj_a_cero():
    """Con el reloj en marcha, llega a cero con el tanque quieto: cuantas vidas quedaban y donde acaba. Es la ruta hasta completar la primera cabina."""
    g = Partida().empieza(lee_ruta()[0]["planeta"])
    js = teclas_de(0)
    n = 0
    while not g.mem[CORRE]:
        g.vuelta(js[n])
        n += 1
    while g.vuelta(js[n]) == CABINA:                       # sale de la cabina
        n += 1
    ini, t, v = g.reloj(), 0, None
    while True:
        antes = g.mem[VIDAS], g.reloj()
        q = g.vuelta()
        t += 1
        if q == FIN:
            break
        if g.mem[VIDAS] == 0xFF and v is None:
            v = antes
    return dict(empieza=ini, vueltas=t, vidas_y_reloj_antes=v)


def plataforma_no_deja():
    """Encima de la plataforma antes de tiempo, con abajo: la velocidad y el salto que mete 0x9EFA. Aqui se escribe en la memoria: la X del tanque."""
    g = Partida().empieza(1)
    x = [q for _n, q, t in g.cabinas() if t == 5][0]
    g.mem[0xA95A], g.mem[0xA95B] = x & 255, x >> 8
    g.vuelta(), g.vuelta()
    for k in range(60):
        g.vuelta("A" if k < 2 else "")
        if g.mem[0xB0A3]:
            break
    encima = g.mem[0xB0A3], g.mem[0xA95C]
    g.vuelta("B")
    return encima, g.mem[LISTA], g.mem[0xA95D], g.mem[0xA965]


def la_primera_no_dispara():
    """De que fichas salen las balas a lo largo de la primera fase de la ruta: cuantas de cada una."""
    g = Partida().empieza(lee_ruta()[0]["planeta"])
    de = {}
    for t in teclas_de(0)[:3000]:
        g.aprieta(t)
        while True:
            q = g.hasta_pc(BUCLE, CABINA, ACABADO, 0xC8AE, 0xCC43, 0xA472)
            if q == 0xA472:
                k = (g.z.iy - 0xA8EA) // 16
                de[k] = de.get(k, 0) + 1
            elif q in (0xC8AE, 0xCC43):
                g.aprieta()
            else:
                break
    return de


def marcador_da_la_vuelta():
    """Con 999.990 puntos, uno mas de diez: vuelve a cero. Aqui se escriben los puntos en la memoria."""
    g = Partida().empieza(1)
    g.mem[0xB57A:0xB580] = bytes([9, 9, 9, 9, 9, 0])
    g.llama(0xB4F7, hl=10)
    return g.puntos()


def luz():
    """La luz de mayusculas: cuantas veces cambia en 60 cuadros del menu, y con el punto de mira encima de un planeta y fuera."""
    g = Partida().hasta_menu()
    cambios = sum(1 for _t, r, v in _aa(g, 200) if r == 255)
    g.a_jugar()
    fuera = _luces(g, 40)
    g.elige_hasta(1, 0xC0F9)
    return cambios, fuera


def _aa(g, n):
    g.al_psg()
    for _ in range(n):
        g.un_cuadro()
    return g.al_psg()


def _luces(g, n):
    g.al_psg()
    for _ in range(n):
        g.un_cuadro()
    return sum(1 for _t, r, _v in g.al_psg() if r == 255)


def en_un_planeta():
    """La luz con el punto de mira parado encima de Alfard: los cambios en cien vueltas."""
    from partida import MIRA
    g = Partida().hasta_menu().a_jugar()
    # la derecha hasta el borde del planeta y a esperar
    for _ in range(400):
        x, _y = g.mira()
        g.aprieta("D" if x < 186 else "")
        g.hasta_pc(MIRA)
        if x >= 186 and g.mem[0xC359] == 0:
            break
    g.al_psg()
    for _ in range(100):
        g.hasta_pc(MIRA)
    return g.mira(), sum(1 for _t, r, _v in g.al_psg() if r == 255)


def con_joystick():
    """Todo con la palanca del puerto 1 y su primer boton: elegir Alfard, correr, saltar y disparar. Devuelve lo que ha cambiado."""
    from partida import MIRA, TANQUE
    DER, IZQ, ARR, BOTON = 8, 4, 1, 0x10
    g = Partida().hasta_menu().a_jugar(palanca=True)
    for _ in range(300):
        x, v = g.mira()[0], g.mem[0xC359]
        v = v - 256 if v > 127 else v
        g.palanca(0xFF & ~(DER if x + v // 4 < 186 and v < 16 else IZQ if x + v // 4 > 192 and v > -16 else 0))
        g.hasta_pc(MIRA)
        if 182 <= x <= 194 and abs(v) < 10:
            break
    g.palanca(0xFF & ~BOTON)
    g.hasta_pc(0xC1C2, tope=20_000_000)
    g.palanca()
    g.hasta_pc(BUCLE)
    out = [(g.heroe_x(), g.mem[TANQUE + 2], g.mem[0xA8FA + 5])]
    for n, b in ((40, DER), (8, ARR), (2, BOTON)):
        for _ in range(n):
            g.palanca(0xFF & ~b)
            g.hasta_pc(BUCLE)
        out.append((g.heroe_x(), g.mem[TANQUE + 2], g.mem[0xA8FA + 5]))
    return out


def sin_poner_iniciales():
    """Se entra en la tabla y no se toca nada: vueltas hasta que se cansa, y lo que queda escrito."""
    g = Partida().empieza(lee_ruta()[0]["planeta"])
    js = teclas_de(0)
    ent = js.index("B")
    n = 0
    while g.vuelta(js[n] if n < ent else "") != FIN:
        n += 1
    while g.hasta_pc(0xD266, INICIAL, 0xD253) != INICIAL:
        g.aprieta("F" if g.pc == 0xD266 else "")
    g.aprieta()
    k = 1
    while g.hasta_pc(INICIAL, 0xB432) == INICIAL:            # 0xCD43 vuelve al menu sin esperar otra tecla
        k += 1
    return k, bytes(g.mem[0x66F0:0x66F9])


def lo_que_nadie_lee():
    """Bytes de la cinta que no se leen ni se ejecutan en toda la partida de la ruta: los de los trozos que se dan por sobras."""
    g = Partida().hasta_menu().a_jugar()
    from partida import MIRA
    n = len(lee_ruta())
    for p in range(n):
        g.elige(lee_ruta()[p]["planeta"])
        for t in teclas_de(p):
            q = g.vuelta(t)
        if q != ACABADO:
            break
        g.aprieta()
        g.hasta_pc(MIRA, 0xCF54)
    trozos = {"notas sin fila": [(a, b) for a, b in ((0x67B3, 0x682E), (0x6852, 0x68CD))], "relleno repetido": [(0x6909, 0x71E0)], "otra version": [(0x71E0, 0x7300), (0x735A, 0x7400)],
              "efectos 8, 9 y 10": [(0x660E, 0x6613), (0x6559, 0x657B)], "ceros": [(0xC36B, 0xC87F)], "colores de sobra": [(0x9C61, 0x9C69)]}
    out = {}
    for k, v in trozos.items():
        out[k] = sum(g.leida[a] or g.fue[a] for x, y in v for a in range(x, y)), sum(y - x for x, y in v)
    return out


if __name__ == "__main__":
    print("reloj sin cabinas:", reloj_quieto())
    print("plataforma antes de tiempo:", plataforma_no_deja())
    print("marcador:", marcador_da_la_vuelta())
    print("luz en el menu y en los planetas:", luz())
    print("luz encima de Alfard:", en_un_planeta())
    print("con el joystick:", con_joystick())
    if os.path.exists(os.path.join(os.path.dirname(AQUI), "tests", "ruta.json")):
        print("balas de cada ficha:", la_primera_no_dispara())
        a, b = musica_del_menu(), musica_del_menu("ABC")
        print("musica: puntero %04X y %04X, iguales %s, tabla %s" % (a[0], b[0], a[1] == b[1], b[2]))
        r = reloj_a_cero()
        print("reloj a cero:", r, "%.0f s" % (r["vueltas"] * .095))
        print("sin poner iniciales:", sin_poner_iniciales())
        print("no se lee:", lo_que_nadie_lee())
