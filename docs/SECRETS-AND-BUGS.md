# Secrets and bugs

## The tape that does not start

The loader is a BASIC program of **221 bytes, and BASIC reads the tape 256 at a time**. Being 35 short, it goes on reading and eats the header of the next file. From there on everything is one place out: each order loads the wrong file, and the last one waits for one that no longer exists. **After ten minutes the tape runs out and the game has not begun.**

There is a mended copy that only pads the loader to 256 bytes, and that one starts. **The game is whole and it is the same.** We checked it both ways, feeding our emulator the tape's signal.

The English edition carries the same 221-byte loader. That suggests the tapes left the factory like this, but it is a guess.

## The record that spoils the music

![the table](imagenes/marcas.png)

The table of records and the menu's music **share a byte**: the last initial in ninth place is the first note (0xCDD0 in `juego.asm`). Whoever gets into the table pushes the others down, that byte changes, and one of the three channels of the music starts from the wrong place. Until the game is loaded again.

That is why, in the table as supplied, there are two scribbles after the last one's Z.

## The snow is the memory

The little screen at the top left shows snow when it has nothing to show. **It is the computer's own memory**: 72 bytes from a random place (0xB1DD). It changes with the MSX model.

## A program inside the program

The tape carries 3,616 bytes that are not used (0x71E0 in `datos.asm`): **an earlier build of the game itself**, just as it was in the memory when it was recorded. Whole routines can be recognised, and even its own `CONTINUARA ...`.

## Tunes that never play

There are six pieces of music that are not in the score and three effects nobody asks for.

## And small things

- **Endless points**: as the clock does not run until a booth is complete, you can go on shooting for as long as you like.
- **The platform defends itself**: press down too early and it throws the tank backwards through the air (0x9EFA).
- **The caps lock light** on the keyboard blinks in time with the music, and when passing over a planet.
- The first of the five enemies never fires (0xA445).
- At one million points the score goes back to zero. We saw it by writing them into the memory.
