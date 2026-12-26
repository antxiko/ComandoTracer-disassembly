# Secretos y fallos

## La cinta que no arranca

El cargador es un programa en BASIC de **221 bytes, y el BASIC lee la cinta de 256 en 256**. Como le faltan 35, sigue leyendo y se come la cabecera del fichero siguiente. A partir de ahí todo se corre un puesto: cada orden carga el fichero que no le toca, y la última espera uno que ya no existe. **A los diez minutos la cinta se acaba y el juego no ha empezado.**

Hay una copia arreglada que solo rellena el cargador hasta 256 bytes, y esa arranca. **El juego está entero y es el mismo.** Lo hemos comprobado de las dos maneras, dándole a nuestro emulador la señal de la cinta.

La edición inglesa lleva el mismo cargador de 221 bytes. Eso apunta a que las cintas salieron así de fábrica, pero es suposición.

## La marca que estropea la música

![la tabla](../imagenes/marcas.png)

La tabla de marcas y la música del menú **comparten un byte**: la última inicial del noveno puesto es la primera nota (0xCDD0 de `juego.asm`). Quien entra en la tabla empuja a los demás hacia abajo, ese byte cambia, y uno de los tres canales de la música empieza por donde no es. Hasta que se vuelve a cargar el juego.

Por eso, en la tabla de fábrica, detrás de la Z del último hay dos garabatos.

## La nieve es la memoria

La pantallita de arriba a la izquierda, cuando no enseña nada, tiene nieve. **Es la memoria del propio ordenador**: 72 bytes de un sitio al azar (0xB1DD). Cambia según el modelo de MSX.

## Un programa dentro del programa

En la cinta viajan 3.616 bytes que no se usan (0x71E0 de `datos.asm`): **un montaje anterior del propio juego**, tal como estaba en la memoria al grabarlo. Se reconocen rutinas enteras y hasta su propio `CONTINUARA ...`.

## Melodías que no suenan

Hay seis trozos de música que no están en la partitura y tres efectos que no pide nadie.

## Y pequeñeces

- **Puntos sin límite**: como el reloj no corre hasta completar una cabina, se puede estar disparando todo el tiempo que se quiera.
- **La plataforma se defiende**: si se pulsa abajo antes de tiempo, lanza el tanque por los aires hacia atrás (0x9EFA).
- **La luz de las mayúsculas** del teclado parpadea al ritmo de la música, y al pasar por encima de un planeta.
- El primero de los cinco enemigos no dispara nunca (0xA445).
- Con un millón de puntos el marcador vuelve a cero. Lo hemos visto escribiéndolos en la memoria.
