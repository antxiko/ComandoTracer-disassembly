# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `tracer.tsx` (53.870 bytes, sha1 `ad3b96b80a3935b382cd1933e1128b70c8627ac9`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los seis listados, vuelve a montar la cinta con ellos, con su cargador corto, y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los seis listados | 53.058 |
| de ellos, código | 13.666 |
| y datos, con nombre | 39.392 |
| bytes sin identificar | 0 |
| instrucciones | 6.790 |
| instrucciones comentadas | 3.351 (49,4 %) |
| rutinas y etiquetas | 691 |

La partida entera, dibujada desde la cinta: 25.756 pantallas comparadas con el juego ejecutado y **0 bytes distintos**. No se ha probado en un MSX de verdad.

## La cinta

| Listado | Qué es |
|---|---|
| `portada.asm` | la pantalla de carga |
| `traslado.asm` | lleva dos ficheros debajo de la BIOS y del BASIC |
| `datos.asm` | los fondos, las letras, los rótulos, la música y los efectos |
| `sprites.asm` | los dibujos que se mueven |
| `marco.asm` | el tercio de arriba de la pantalla |
| `juego.asm` | el programa |

**El juego trae los dibujos adonde está la BIOS.** Antes, copia a la memoria los 6.030 primeros bytes de la BIOS, y a partir de ahí llama a su copia.

| En `juego.asm` | |
|---|---|
| `pon_las_piedras` (0x9DFA) | las piedras |
| `persigue` (0xA1E8) | perseguir al tanque |
| `disparan_los_enemigos` (0xA42A) | disparan los enemigos |
| `pinta_todo` (0xA5A3) | las figuras |
| `nace_otro` (0xAE0E) | nace un enemigo |
| `recoge_cilindro` (0xB055) | recoger un cilindro |
| `pantallita_nieve` (0xB1DD) | la nieve |
| `se_acabo_el_tiempo` (0xB305) | se acabó el tiempo |
| `radar` (0xB4C2) | los números de abajo |
| `pinta_el_fondo` (0xB601) | el fondo |
| `pinta_el_suelo` (0xB84C) | el suelo |
| `vuelca_los_dibujos` (0xBAA3) | a la pantalla |
| `menu` (0xBB27) | el menú |
| `va_a_grisum` (0xC188) | ir a Grisum |
| `cabina` (0xC87F) | una cabina |
| `pinta_la_tabla` (0xCD45) | la tabla de marcas |
| `planeta_acabado` (0xCEFF) | el planeta estalla |

## Cómo se mueve

- **Tres velocidades a la vez.** El fondo lejano se corre un punto por vuelta; la llanura, más deprisa; el suelo, a la velocidad del tanque.
- **La llanura es un solo byte por línea**, repetido 26 veces. Para moverla basta con girar 40 bytes (0x9AD5).
- **El suelo son ocho copias corridas de antemano**: se elige la que toca.
- **Todo se monta en memoria por capas** y se manda entero: fondo, llanura, estrellas, figuras y suelo. Salen unas once imágenes por segundo.
- Los colores están guardados como los del Spectrum y se traducen con una tabla.
