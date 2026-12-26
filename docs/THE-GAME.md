# The game

![the loading screen](imagenes/pantalla_de_carga.png)

*The loading screen (0x9C40 in `portada.asm`). Signed López.*

A tank that jumps around three planets: Alfard, Zorax and Grisum. Each has several booths and a platform. You have to gather red, green and white cylinders, **put one of each colour into every booth**, take off, and the planet blows up. With all three destroyed, it is over.

**Beware: the surviving tape does not start by itself.** Something is wrong with the loader, not with the game: [Secrets and bugs](SECRETS-AND-BUGS.html).

![the menu](imagenes/menu.png)

*KEYBOARD, JOYSTICK, DEFINE, START.*

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Left and right | O and P | stick |
| Jump | Q | up |
| Enter a booth, take off | A | down |
| Fire | space | button 1 |
| Pause | STOP | STOP |
| Back to the menu | ESC | ESC |

On the menu: 1 keyboard, 2 joystick, 3 change the keys and 0 start.

![changing the keys](imagenes/definir_teclas.png)

## The rules

- **Energy** is 48 points. Each bullet and each crash takes one.
- **Three lives on each planet**: on arriving at one you start again with them all.
- **The clock is stopped until the first booth is complete.** Then it starts running, and if it reaches zero the game is over, however many lives are left (0xB305 in `juego.asm`).
- **The rocks** do no harm: you can stand on them, and from the side they throw the tank back.
- **The enemies** fall to one shot and never run out. You need not kill any.

![losing a life](imagenes/pierde_vida.gif)

## What you pick up

![the objects](imagenes/objetos.png)

*POW, the alarm clock, a cylinder and the disc.*

![POW](imagenes/objeto_pow.gif)

*POW: eight points of energy.*

![the alarm clock](imagenes/objeto_reloj_parado.gif)

*The alarm clock stops the time for a little over a minute.*

![a cylinder](imagenes/objeto_cilindro.gif)

*The cylinders. Six fit: **the seventh throws the first one out.***

![invulnerable](imagenes/objeto_invulnerable.gif)

![rapid fire](imagenes/objeto_disparo_continuo.gif)

*The disc: once in four it makes you invulnerable (a fist shows) and the rest of the time it gives rapid fire (a bolt shows).*

## The booths

![a booth](imagenes/cabina_a_medias.gif)

Left and right choose a cylinder, and fire puts it in **if it is the colour whose turn it is**: red, green and white, in that order. The square with the tank is the way out.

![the booth complete](imagenes/cabina_completa_y_reloj.gif)

*The first booth complete: its number turns white and the clock starts running.*
