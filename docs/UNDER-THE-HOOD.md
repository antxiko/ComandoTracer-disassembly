# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `tracer.tsx` (53,870 bytes, sha1 `ad3b96b80a3935b382cd1933e1128b70c8627ac9`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the listing tests
    make test_juego   # the game tests (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the six listings, puts the tape together from them, short loader and all, and compares it whole with the original.

## The figures

| | |
|---|---|
| bytes in the six listings | 53,058 |
| of which, code | 13,666 |
| and data, named | 39,392 |
| unidentified bytes | 0 |
| instructions | 6,790 |
| commented instructions | 3,351 (49.4%) |
| routines and labels | 691 |

The whole game played, drawn from the tape: 25,756 screens compared with the game running and **0 bytes different**. It has not been tried on a real MSX.

## The tape

| Listing | What it is |
|---|---|
| `portada.asm` | the loading screen |
| `traslado.asm` | takes two files underneath the BIOS and BASIC |
| `datos.asm` | the backgrounds, the letters, the captions, the music and the effects |
| `sprites.asm` | the drawings that move |
| `marco.asm` | the top third of the screen |
| `juego.asm` | the program |

**The game puts its drawings where the BIOS is.** Before that it copies the first 6,030 bytes of the BIOS into memory, and from then on calls its own copy.

| In `juego.asm` | |
|---|---|
| `pon_las_piedras` (0x9DFA) | the rocks |
| `persigue` (0xA1E8) | chasing the tank |
| `disparan_los_enemigos` (0xA42A) | the enemies fire |
| `pinta_todo` (0xA5A3) | the figures |
| `nace_otro` (0xAE0E) | an enemy is born |
| `recoge_cilindro` (0xB055) | picking up a cylinder |
| `pantallita_nieve` (0xB1DD) | the snow |
| `se_acabo_el_tiempo` (0xB305) | time is up |
| `radar` (0xB4C2) | the numbers at the bottom |
| `pinta_el_fondo` (0xB601) | the background |
| `pinta_el_suelo` (0xB84C) | the ground |
| `vuelca_los_dibujos` (0xBAA3) | to the screen |
| `menu` (0xBB27) | the menu |
| `va_a_grisum` (0xC188) | going to Grisum |
| `cabina` (0xC87F) | a booth |
| `pinta_la_tabla` (0xCD45) | the table of records |
| `planeta_acabado` (0xCEFF) | the planet blows up |

## How it moves

- **Three speeds at once.** The far background shifts one dot per turn; the plain, faster; the ground, at the speed of the tank.
- **The plain is a single byte per line**, repeated 26 times. To move it, turning 40 bytes is enough (0x9AD5).
- **The ground is eight copies shifted beforehand**: the right one is picked.
- **Everything is built in memory in layers** and sent over whole: background, plain, stars, figures and ground. Some eleven pictures per second come out.
- The colours are stored like the Spectrum's and translated with a table.
