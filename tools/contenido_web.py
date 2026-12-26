#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Comando Tracer'
EDITOR = 'Dinamic'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/ComandoTracer-disassembly'
SHA1 = 'ad3b96b80a3935b382cd1933e1128b70c8627ac9'
TAM = 53058
CODIGO = 13666
DATOS = 39392
RUTINAS = 691
INSTRUCCIONES = 6790
COMENTARIOS = 3351


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Comando Tracer</em> es un juego de Zeus Software y Dinamic de 1988 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Comando Tracer</em> is a 1988 Zeus Software and Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Comando Tracer - desensamblado comentado',
        'claim': 'Un tanque, tres planetas y 24 cabinas que llenar. Aqu&iacute; est&aacute;n <b>los tres planetas enteros</b>, '
                 'la soluci&oacute;n y el juego <b>acabado de principio a fin</b>. Y sus secretos: <b>una cinta que no '
                 'arranca</b> por 35 bytes, una marca que <b>estropea la m&uacute;sica</b> y una nieve que es <b>la memoria de '
                 'tu MSX</b>.',
        'ficha': ['Dinamic - <b>(c) 1988</b>',
                  'programa de <b>Ricardo Puerto</b>',
                  'gr&aacute;ficos de <b>Ra&uacute;l L&oacute;pez</b>',
                  'm&uacute;sica de <b>Javier Cubedo</b>',
                  '<b>Zeus Software</b>',
                  '<b>cinta</b>',
                  'Volcado <b>ad3b96b8...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Comando Tracer - commented disassembly',
        'claim': 'A tank, three planets and 24 booths to fill. Here are <b>the three planets whole</b>, the solution and the '
                 'game <b>finished from beginning to end</b>. And its secrets: <b>a tape that does not start</b> for want of 35 '
                 "bytes, a record that <b>spoils the music</b> and a snow that is <b>your MSX's memory</b>.",
        'ficha': ['Dinamic - <b>(c) 1988</b>',
                  'program by <b>Ricardo Puerto</b>',
                  'graphics by <b>Ra&uacute;l L&oacute;pez</b>',
                  'music by <b>Javier Cubedo</b>',
                  '<b>Zeus Software</b>',
                  '<b>tape</b>',
                  'Dump <b>ad3b96b8...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the rules, the objects and the booths',
   'las teclas, las reglas, los objetos y las cabinas'),
  ('THE-PLANETS.html',
   'LOS-PLANETAS.html',
   'The planets',
   'Los planetas',
   'the three maps, the solution and the ending',
   'los tres mapas, la soluci&oacute;n y el final'),
  ('THE-ENEMIES.html', 'LOS-ENEMIGOS.html', 'The enemies', 'Los enemigos', 'all twelve, one by one', 'los doce, uno por uno'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the tank, the landscapes and the panel',
   'el tanque, los paisajes y el tablero'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   "the menu's music and ten effects, in MP3",
   'la m&uacute;sica del men&uacute; y diez efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the tape that does not start, the record that spoils the music and the snow',
   'la cinta que no arranca, la marca que estropea la m&uacute;sica y la nieve')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the program and three speeds at once',
   'la cinta, el programa y tres velocidades a la vez')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_de_carga.png'
