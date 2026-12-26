# El juego

![la pantalla de carga](../imagenes/pantalla_de_carga.png)

*La pantalla de carga (0x9C40 de `portada.asm`). Firmada, López.*

Un tanque que salta por tres planetas: Alfard, Zorax y Grisum. En cada uno hay varias cabinas y una plataforma. Hay que juntar cilindros rojos, verdes y blancos, **meter uno de cada color en cada cabina**, despegar, y el planeta estalla. Con los tres destruidos se acaba.

**Ojo: la cinta que se conserva no arranca sola.** Le pasa algo al cargador, no al juego: [Secretos y fallos](SECRETOS-Y-FALLOS.html).

![el menú](../imagenes/menu.png)

## Las teclas

| | Teclado | Joystick |
|---|---|---|
| Izquierda y derecha | O y P | palanca |
| Saltar | Q | arriba |
| Entrar en una cabina, despegar | A | abajo |
| Disparar | espacio | botón 1 |
| Pausa | STOP | STOP |
| Volver al menú | ESC | ESC |

En el menú: 1 teclado, 2 joystick, 3 cambiar las teclas y 0 empezar.

![cambiar las teclas](../imagenes/definir_teclas.png)

## Las reglas

- **La energía** son 48 puntos. Cada bala y cada choque quitan uno.
- **Tres vidas en cada planeta**: al llegar a uno se empieza otra vez con todas.
- **El reloj está parado hasta que se completa la primera cabina.** Entonces empieza a correr, y si llega a cero se acaba la partida, queden las vidas que queden (0xB305 de `juego.asm`).
- **Las piedras** no hacen daño: se pisan por arriba, y de lado echan el tanque hacia atrás.
- **Los enemigos** caen de un disparo y no se acaban nunca. No hace falta matar a ninguno.

![pierde una vida](../imagenes/pierde_vida.gif)

## Lo que se recoge

![los objetos](../imagenes/objetos.png)

*POW, el despertador, un cilindro y el disco.*

![POW](../imagenes/objeto_pow.gif)

*POW: ocho puntos de energía.*

![el despertador](../imagenes/objeto_reloj_parado.gif)

*El despertador para el reloj algo más de un minuto.*

![un cilindro](../imagenes/objeto_cilindro.gif)

*Los cilindros. Caben seis: **el séptimo echa fuera al primero.***

![invulnerable](../imagenes/objeto_invulnerable.gif)

![disparo continuo](../imagenes/objeto_disparo_continuo.gif)

*El disco: una de cada cuatro veces hace invulnerable (sale un puño) y las demás da disparo continuo (sale un rayo).*

## Las cabinas

![una cabina](../imagenes/cabina_a_medias.gif)

Con izquierda y derecha se elige un cilindro, y con disparo se mete **si es del color que toca**: rojo, verde y blanco, por ese orden. La casilla del tanque es la salida.

![la cabina completa](../imagenes/cabina_completa_y_reloj.gif)

*La primera cabina completa: su número se queda en blanco y el reloj echa a andar.*
