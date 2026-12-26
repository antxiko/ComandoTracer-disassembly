#!/usr/bin/env python3
"""Hace los src/*.mano de los listados que solo tienen datos y src/tablas.mano (las tablas y variables del programa). Los limites salen de los
punteros del propio juego. Se ejecuta una vez; tools/anota.py lo junta con lo escrito a mano."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")


def raw(m):
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        return f.read()


J, DAT = raw("juego"), raw("datos")


def jb(a):
    return J[a - 0x9901]


def jw(a):
    return jb(a) | jb(a + 1) << 8


def b(a):
    return DAT[a - 0x4000]


def w(a):
    return b(a) | b(a + 1) << 8


def escribe(m, cab, R, fin):
    with open(os.path.join(RAIZ, "src", m + ".mano"), "w", encoding="utf-8", newline="\n") as f:
        f.write("# Hecho por tools/notas_datos.py\n")
        for ln in cab:
            f.write(ln + "\n")
        p = None
        for a, z, n, t, ff in sorted(R):
            if p is not None and a != p and fin:
                raise SystemExit("%s: hueco o solape en %04X, venia de %04X" % (m, a, p))
            p = z
            f.write("D 0x%04x 0x%04x %s %s\n" % (a, z, n, t))
            f.write("F 0x%04x %s\n" % (a, ff or 16))


QUE = {7: "POW", 8: "objeto del reloj", 9: "cilindro de color", 10: "objeto de ayuda", 11: "enemigo de Zorax que asoma del suelo",
       12: "enemigo de Zorax que cae a la altura del tanque", 13: "enemigo de Zorax que corre y salta", 14: "enemigo de Zorax que persigue",
       15: "enemigo de Alfard que va y viene botando", 16: "enemigo de Alfard que va y viene", 17: "enemigo de Alfard que da botes",
       18: "enemigo de Alfard que sube ondulando", 19: "enemigo de Grisum que va y viene botando", 20: "enemigo de Grisum que persigue",
       21: "enemigo de Grisum que va y viene", 22: "enemigo de Grisum que asoma del suelo"}


def sprites():
    R = []
    q = 0x178E
    for i in range(10):
        t = "El tanque, 24x16: " + ("rodando a la derecha, %d de 4" % (i + 1) if i < 4 else "encogido a la derecha" if i == 4 else
                                "rodando a la izquierda, %d de 4" % (i - 4) if i < 9 else "encogido a la izquierda")
        R.append((q, q + 96, "tanque_%d" % i, t, 24))
        q += 96
    for n, t in ((4, "cabina"), (5, "plataforma"), (6, "piedra")):
        for i in range(4):
            R.append((q, q + 192, "%s_%d" % (t, i), "%s, 32x24, corrida %d puntos" % (t.capitalize(), 2 * i), 16))
            q += 192
    for i in range(4):
        R.append((q, q + 32, "bala_%d" % i, "Bala enemiga, 16x8, corrida %d puntos" % (2 * i), 16))
        q += 32
    R.append((q, q + 16, "disparo_dibujo", "Disparo del tanque, 8x8", 16))
    q += 16
    for i, t in enumerate(("mirando a la derecha, corta", "mirando a la derecha, larga", "mirando a la izquierda, corta", "mirando a la izquierda, larga")):
        R.append((q, q + 16, "llama_%d" % i, "Llama del escape, 8x8: " + t, 16))
        q += 16
    for n in range(7, 0x17):
        for i in range(4):
            R.append((q, q + 96, "tipo_%02d_%d" % (n, i), "Tipo %d, %s, 24x16, corrido %d puntos" % (n, QUE[n], 2 * i), 24))
            q += 96
    for i in range(6):
        R.append((q, q + 96, "explosion_%d" % i, "Explosion, 24x16, cuadro %d de 6" % (i + 1), 24))
        q += 96
    assert q == 0x3F5E
    escribe("sprites", ["B 0x178e ===== LOS DIBUJOS QUE SE MUEVEN =====",
                        "B 0x178e Cada byte de dibujo va precedido de su mascara. Las lineas van de dos en dos: la primera de izquierda a derecha y la segunda de",
                        "B 0x178e derecha a izquierda, para que 0xA5F5 no tenga que volver al principio. De lo que se mueve hay cuatro copias, corridas 0, 2, 4 y 6 puntos.",
                        "B 0x178e En la cinta cargan en 0xA5AE; 0xCE6F los trae aqui, a la RAM de debajo de la BIOS, detras de una copia de sus primeros 6.030 bytes."], R, True)


EF = {1: "el arranque, la entrada en la cabina y la energia que se hace puntos", 2: "recoger, elegir planeta y el tiempo que se hace puntos", 3: "dano",
      4: "enemigo destruido", 5: "disparo", 6: "tropezon con una piedra", 7: "bala enemiga y cambio de letra", 8: "no lo pide nadie", 9: "no lo pide nadie",
      10: "no lo pide nadie", 11: "la cortina", 12: "cilindro puesto", 13: "mover la marca de la cabina"}


def dibujo(R, a, n, t):
    h, an = b(a), b(a + 1)
    z = a + 2 + h * an + h // 8 * an
    R.append((a, z, n, "%s: alto en lineas, ancho en casillas, dibujo por lineas y atributos del Spectrum. %dx%d" % (t, 8 * an, h), "2,%d" % an))
    return z


def datos():
    R = []
    for i, p in enumerate(("Zorax", "Alfard", "Grisum")):
        n = p.lower()
        R.append((0x4000 + 64 * i, 0x4040 + 64 * i, "suelo_" + n, "La franja del suelo de %s: 32x16, se repite" % p, 4))
        q = 0x40C0 + 0x300 * i
        R.append((q, q + 0x300, "casillas_" + n, "Las 64 casillas del fondo lejano de %s: ocho bytes de dibujo y cuatro atributos del Spectrum, uno por cada color que puede llevar" % p, "8,4," * 63 + "8,4"))
        q = 0x49C0 + 0x500 * i
        R.append((q, q + 0x500, "mapa_" + n, "El fondo lejano de %s: 256 columnas de cinco casillas, de arriba abajo. Bits 0 a 5, la casilla; 6 y 7, cual de sus colores" % p, 5))
    R.append((0x58C0, 0x5AA0, "letras", "Las letras, de 8x8: del espacio (0x20) a la 0x5B", 8))
    R.append((0x5AA0, 0x5AA1, "relleno_letras", "Un cero", None))
    R.append((0x5AA1, 0x5B50, "tambor", "El tambor de cifras: diez de 16 lineas y otra vez el principio del 0, para que al girar no se acabe", 16))
    q = 0x5B50
    for n, t in (("dibujo_zeus", "El rotulo ZEUS de los lados del menu"), ("dibujo_tablero", "El tablero de abajo"), ("dibujo_zorax", "Zorax"), ("dibujo_alfard", "Alfard"),
                 ("dibujo_grisum_1", "Grisum, la parte de arriba"), ("dibujo_grisum_2", "Grisum, el resto"), ("dibujo_escudo", "Aviso de invulnerabilidad en la pantallita"),
                 ("dibujo_metralla", "Aviso de disparo continuo en la pantallita"), ("dibujo_maquina", "La maquina de la cabina"), ("dibujo_columna", "La columna de la cabina"),
                 ("dibujo_rotulo", "El rotulo TRACER")):
        q = dibujo(R, q, n, t)
    assert q == 0x6559
    p = {jw(0xD774 + 2 * i): i for i in range(1, 14)}
    qq = sorted(p) + [0x66A6]
    for a, z in zip(qq, qq[1:]):
        R.append((a, z, "efecto_%02d" % p[a], "Efecto %d (%s): volumen, tono, ruido y parte alta del periodo; parte baja. 0xFF, fin" % (p[a], EF[p[a]]), 2))
    R.append((0x66A6, 0x66A8, "relleno_efectos", "Dos 0xFF", None))
    R.append((0x66A8, 0x66F8, "marcas", "Las nueve mejores marcas: seis cifras y tres iniciales cada una. A la novena le falta un byte: su tercera inicial es el primero de la partitura", 9))
    R.append((0x66F8, 0x6738, "partitura", "La musica, por filas: lo que toca cada canal y la forma del volumen. Acaba en 0xFFFF", "w4"))
    FN = {}
    for f, a in enumerate(range(0x66F8, 0x6730, 8)):
        for c in range(3):
            FN.setdefault(w(a + 2 * c), []).append("%s%d" % ("ABC"[c], f + 1))
    a = 0x6738
    while a < 0x68CD:
        z = a
        while b(z) != 0xFF:
            z += 3
        t = "Notas: interrupciones que dura y periodo; 0xFF, fin. " + ("Canal y fila: " + ", ".join(FN[a]) if a in FN else "Ninguna fila la pide: no suena")
        R.append((a, z + 3, "notas_%04x" % a, t, 3))
        a = z + 3
    assert a == 0x68CD and all(x in [r[0] for r in R] for x in FN)
    R.append((0x68CD, 0x68EB, "volumen_1", "La forma del volumen de las filas 4 a 7: diez pasos por canal", 10))
    R.append((0x68EB, 0x6909, "volumen_2", "La forma del volumen de las filas 1 a 3: diez pasos por canal", 10))
    R.append((0x6909, 0x71E0, "relleno_repetido", "Sobras: 48 bytes repetidos 47 veces. No los lee nadie", "1,48"))
    R.append((0x71E0, 0x7400, "resto_de_otra_version", "Sobras: un trozo del programa de otro montaje, el que ocupaba 0xC000-0xC21F. No lo lee ni lo ejecuta nadie; en 0x7300, 0xC966 guarda la llanura mientras se esta en una cabina", 16))
    R.append((0x7400, 0x8000, "bufer", "El bufer de la pantalla: 96 lineas de 32 bytes. En la cinta trae mas programa del otro montaje (0xC220-0xCE1F), que se borra al pintar", 16))
    escribe("datos", ["B 0x4000 ===== FONDOS, LETRAS, ROTULOS, MUSICA Y EFECTOS =====",
                      "B 0x4000 En la cinta cargan en 0x8E20; 0xCE6F los trae aqui, a la RAM de debajo del BASIC. Los colores van como atributos del Spectrum.",
                      "B 0x71e0 Lo que hay desde aqui es la memoria tal como estaba al grabar la cinta: el programa de una version anterior, en 0xC000-0xCE1F."], R, True)


def marco():
    escribe("marco", ["B 0x8a00 ===== EL TERCIO DE ARRIBA DE LA PANTALLA =====",
                      "B 0x8a00 0xB967 lo copia a la VRAM. Al empezar a jugar, el fondo lejano ocupa este sitio; por eso, antes de volver al menu, 0xB995 lee el marco de la VRAM."],
            [(0x8A00, 0x9200, "marco_dibujo", "256 casillas de 8x8, por filas", 8), (0x9200, 0x9300, "marco_colores", "Un color del MSX por casilla", 32)], True)


def tablas():
    R = []

    def d(a, z, n, t, f=None):
        R.append((a, z, n, t, f))
    d(0x9AF7, 0x9AF9, "pila_guardada", "La pila del principio", "w1")
    d(0x9AF9, 0x9B53, "escenario", "Del planeta en el que se esta: 40 lineas de llanura, 24 colores del cielo, tres bytes que nadie lee, cinco colores de la llanura, dos que nadie lee y 16 colores del suelo", "40,24,3,5,2,8")
    for i, p in enumerate(("Zorax", "Alfard", "Grisum")):
        d(0x9B53 + 90 * i, 0x9BAD + 90 * i, "escenario_" + p.lower(), "Lo mismo, de " + p, "40,24,3,5,2,8")
    d(0x9C61, 0x9C69, "resto_escenario", "Ocho colores mas, que nadie lee")
    d(0x9C69, 0x9CB1, "escenario_cabina", "La llanura y los colores del suelo de las cabinas", "40,24,3,5")
    d(0x9CB1, 0x9CB3, "resto_cabina", "Dos ceros")
    d(0x9CB3, 0x9CF3, "sprites_vdp", "Los dos unicos sprites del VDP, de 16x16: el punto de mira y el cilindro puesto", 8)
    d(0x9CF3, 0x9D03, "suelo_corregido", "El principio del suelo de Zorax, que la busqueda de RAM machaca: 0x990B lo repone", 4)
    d(0xA7C0, 0xA7C6, "cabinas_por_planeta", "De Alfard, Zorax y Grisum: distancia entre cabinas (en fichas de 16 bytes) y cuantas, contando la plataforma", 2)
    d(0xA7C6, 0xA7F6, "rutinas_por_tipo", "Tipos 0 a 23. Del 4 al 6 no se mueven", "w8")
    d(0xA7F6, 0xA802, "cuadros_explosion", "Los seis cuadros de la explosion", "w6")
    d(0xA802, 0xA80A, "variables_1", "La X de la pantalla, la espera del disparo, uno que nadie usa, la explosion del tanque, la cuenta de objetos, el color y el parpadeo", "w1,1")
    d(0xA80A, 0xA81A, "onda", "Una vuelta de la onda", 16)
    d(0xA81A, 0xA822, "velocidades", "Las ocho velocidades al azar", 8)
    d(0xA822, 0xA831, "escalones_del_salto", "Lo que sube o baja en cada escalon del salto; los cuatro ultimos, el rebote", 15)
    d(0xA831, 0xA832, "velocidad", "La velocidad del tanque partida por dos")
    d(0xA832, 0xA83A, "dibujos_llama", "Los de la llama: a la derecha y a la izquierda, corta y larga", "w2")
    d(0xA83A, 0xA84A, "dibujos_rodar", "Los del tanque: cuatro a la derecha y cuatro a la izquierda", "w4")
    d(0xA84A, 0xA8EA, "dibujos_por_tipo", "Cuatro por tipo, del 3 al 22. Llevan 0x6C0D de mas: las direcciones que tendrian los sprites cargados en 0x839B, no aqui", "w4")
    d(0xA8EA, 0xA9BA, "fichas", "Trece fichas de 16 bytes: la llama, tres disparos, tres balas, el tanque y cinco enemigos", 16)
    d(0xA9BA, 0xAA0A, "fichas_cascotes", "Cinco cascotes", 16)
    d(0xAA0A, 0xAA3A, "fichas_de_sobra", "Sitio para tres mas, que nadie usa", 16)
    d(0xAB4F, 0xAB59, "velocidad_cascotes", "Velocidad en X y en Y de cada uno", 2)
    d(0xAB59, 0xAB6E, "caida", "Lo que caen los cascotes; desde 0xAB5D, tambien los enemigos que se hunden", 21)
    d(0xAB6E, 0xAB76, "dibujos_cascote", "Sus cuatro dibujos", "w4")
    d(0xAB76, 0xABB6, "cascote", "El cascote, 16x4, corrido 0, 2, 4 y 6 puntos: mascara y dibujo", 16)
    d(0xABB6, 0xABBE, "nacen_objetos", "Donde nacen los objetos: energia, reloj, cilindro y ayuda", "w4")
    d(0xABBE, 0xABC6, "nacen_enemigos", "Los cuatro enemigos del planeta: 0xC118, 0xC150 y 0xC188 los copian de los tres siguientes", "w4")
    d(0xABC6, 0xABCE, "enemigos_alfard", "Alfard: tipos 15, 16, 17 y 18", "w4")
    d(0xABCE, 0xABD6, "enemigos_zorax", "Zorax: tipos 11, 12, 13 y 14", "w4")
    d(0xABD6, 0xABDE, "enemigos_grisum", "Grisum: tipos 19, 20, 21 y 22", "w4")
    d(0xABDE, 0xABE6, "da_cada_objeto", "Lo que hace cada objeto al recogerla", "w4")
    d(0xAD17, 0xAD23, "puntos_por_tipo", "Lo que da cada enemigo, del tipo 11 al 22", 4)
    d(0xAED5, 0xAED9, "colores_de_cilindro", "Rojo, verde y blanco, y otra vez blanco", 4)
    d(0xB09C, 0xB09D, "ultima_ranura", "La ultima ranura ocupada")
    d(0xB09D, 0xB0A3, "ranuras", "Los seis cilindros que se llevan", 6)
    d(0xB0A3, 0xB0A5, "encima_de", "Encima de la plataforma; delante de una cabina", 1)
    d(0xB0FF, 0xB100, "cuenta_interrupciones", "Una de cada cuatro")
    d(0xB220, 0xB226, "ayudas", "La linea que se borra, lo que queda, y las dos ayudas", "w2,1")
    d(0xB30D, 0xB315, "variables_reloj", "Las tres cifras, lo que les falta por girar, si corre y cuanto queda parado", "3,2,1,w1")
    d(0xB3CE, 0xB3D0, "variables_energia", "La que queda por quitar y la que hay", 1)
    d(0xB3F2, 0xB3F3, "vidas", "Las que quedan")
    d(0xB474, 0xB475, "paso_parpadeo", "Por donde va el parpadeo del marcador")
    d(0xB475, 0xB479, "colores_marcador", "Los cuatro colores del adorno del marcador", 4)
    d(0xB479, 0xB481, "colores_plataforma", "Los ocho colores de la plataforma en el radar", 8)
    d(0xB481, 0xB486, "resto_colores", "Cinco bytes que nadie lee")
    d(0xB4B1, 0xB4B2, "parpadeo_cilindro", "El del aviso de cilindro")
    d(0xB57A, 0xB580, "puntos", "Seis cifras", 6)
    d(0xB580, 0xB581, "puntos_de_sobra", "Uno que nadie usa")
    d(0xB581, 0xB586, "sumando", "Lo que se suma: cinco cifras", 5)
    d(0xB586, 0xB587, "cifra_que_toca", "La cifra que toca pintar")
    d(0xB587, 0xB593, "texto_game_over", "GAME OVER, entre espacios")
    d(0xBA8D, 0xBA94, "colores_columna", "Los de la columna del fondo; sobran dos", 7)
    d(0xBA94, 0xBA96, "sitio_del_fondo", "Por que punto va el fondo lejano, de 2.048", "w1")
    d(0xBA96, 0xBA98, "resto_fondo", "Dos bytes que nadie usa")
    d(0xBA98, 0xBA99, "sitio_del_suelo", "Por que punto va la franja del suelo")
    d(0xBA99, 0xBAA3, "estrellas", "La X de las diez estrellas", 10)
    d(0xBC6D, 0xBC70, "texto_flecha", "Espacio, flecha y espacio")
    d(0xBCCE, 0xBCF3, "textos_menu", "TECLADO, JOYSTICK, DEFINIR y EMPEZAR. La ultima letra de cada texto lleva el bit 7", "9,10,9,9")
    d(0xBCF3, 0xBD7F, "textos_teclas", "Los nombres de las siete teclas, de 20 letras cada uno", 20)
    d(0xBD7F, 0xBD86, "teclas", "Izquierda O, derecha P, arriba Q, abajo A, disparo espacio, reinicio ESC, pausa STOP: la fila por ocho mas el bit", 7)
    d(0xBD86, 0xBD87, "tecla_de_sobra", "SELECT: una octava tecla que nadie mira")
    d(0xBD87, 0xBE17, "nombres_teclas", "Dos letras por tecla, en el orden del teclado: 9 filas de 8", 16)
    d(0xBE17, 0xBE18, "mandos", "0, teclado; 1, palanca")
    d(0xBFBE, 0xBFBF, "cuenta_luz", "Para la luz de mayusculas")
    d(0xC303, 0xC314, "textos_planetas", "ZORAX, ALFARD y GRISUM", "5,6,6")
    d(0xC314, 0xC31A, "texto_fase", "FASE y la cifra, que pone 0xC22F", 6)
    d(0xC31A, 0xC325, "texto_flechas", "Once flechas hacia arriba (la letra = es ese dibujo), que se pintan en negro: 0xB4C2 enciende la que toca", 11)
    d(0xC325, 0xC359, "punto_de_mira", "Trece posiciones: Y, X, dibujo y color", 4)
    d(0xC359, 0xC35B, "velocidad_mira", "La del punto de mira: X e Y", 1)
    d(0xC35B, 0xC367, "resto_mira", "Doce bytes que nadie lee")
    d(0xC367, 0xC36B, "planetas", "Destruidos: Zorax, Alfard y Grisum; y en cual se esta", 1)
    d(0xC36B, 0xC87F, "ceros", "1.300 ceros que nadie lee", 32)
    d(0xCB74, 0xCB80, "sprites_fuera", "Tres sprites fuera de la pantalla: el dibujo del cilindro y sus colores, rojo oscuro, verde oscuro y gris", 4)
    d(0xCCFB, 0xCD02, "variables_cabina", "La plataforma en el radar, los parpadeos, la ranura elegida, la cabina y si esta completa", "w1,1")
    d(0xCD02, 0xCD12, "ficha_cabina", "Una ficha para los dibujos de la cabina", 16)
    d(0xCD12, 0xCD30, "claves", "Las tres ranuras de cada una de las diez cabinas", 3)
    d(0xCEFB, 0xCEFF, "variables_marcas", "La inicial, el puesto y donde se pinta", "1,1,w1")
    d(0xCF73, 0xCF81, "texto_continuara", "CONTINUARA ...", 14)
    d(0xCF81, 0xCF83, "instrucciones", "or e y xor e", 1)
    d(0xCF95, 0xCF9B, "rutinas_planeta", "La que dibuja cada uno", "w3")
    d(0xD164, 0xD168, "pasos_recta", "El paso en diagonal y el recto", "w2")
    d(0xD1B4, 0xD1B6, "variables_interrupcion", "Una de cada dos; y quien mueve los efectos", 1)
    d(0xD2FF, 0xD327, "degradados", "Cinco de ocho colores, para las letras", 8)
    d(0xD39B, 0xD3A3, "puntos_del_byte", "Los ocho puntos de un byte", 8)
    d(0xD44A, 0xD452, "colores_sin_brillo", "Los del Spectrum en el MSX: negro, azul, rojo, magenta, verde, celeste, amarillo y blanco", 8)
    d(0xD452, 0xD45A, "colores_con_brillo", "Los mismos, con brillo", 8)
    d(0xD485, 0xD487, "semilla", "El azar", "w1")
    d(0xD53B, 0xD53D, "mandos_leidos", "Los de ahora y los de antes", 1)
    d(0xD53D, 0xD546, "palanca", "Las nueve posiciones de la palanca, con los bits de las teclas", 9)
    d(0xD5CD, 0xD5D0, "variables_ranura", "Pagina, ranura primaria y secundaria", 1)
    d(0xD75C, 0xD76A, "registros_sonido", "Los catorce del chip", 14)
    d(0xD76A, 0xD770, "por_donde_van", "El efecto de cada canal", "w3")
    d(0xD770, 0xD773, "que_suena", "El numero de efecto de cada canal", 3)
    d(0xD773, 0xD774, "efecto_vacio", "0xFF: nada que tocar")
    d(0xD774, 0xD790, "tabla_efectos", "Los catorce efectos; el 0, vacio", "w7")
    d(0xD7E2, 0xD85A, "textos_titulos", "Los titulos: el juego, el programa, los graficos, la musica y las dos casas", "14,26,20,20,20,20")
    d(0xD9EA, 0xD9F0, "variables_musica", "Por donde va la partitura, su principio, el paso de los efectos y la luz", "w2,1")
    d(0xD9F0, 0xDA0E, "formas_del_volumen", "Diez pasos por canal", 10)
    d(0xDA0E, 0xDA32, "canales", "Tres fichas de doce bytes", 12)
    d(0xDA32, 0xDA33, "resto_final", "Un byte que nadie lee")
    escribe("tablas", [], R, False)
    # que cubran justo lo que el trazado deja como datos
    import json
    with open(os.path.join(W, "juego.trace.json"), encoding="utf-8") as f:
        T = json.load(f)["blocks"]
    hay = set()
    for a, z, *_r in R:
        assert not hay & set(range(a, z)), hex(a)
        hay |= set(range(a, z))
    dat = {x for k, a, z in T if k != "c" for x in range(a, z)}
    print("sin nota:", [hex(x) for x in sorted(dat - hay)][:20], "de mas:", [hex(x) for x in sorted(hay - dat)][:20])


def main():
    sprites()
    datos()
    marco()
    tablas()


if __name__ == "__main__":
    main()
