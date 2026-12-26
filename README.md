# Comando Tracer - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Comando Tracer** (Dinamic, 1988) for the MSX, a tape.

- **100 %** of the binary explained: 13,666 bytes of code and 39,392 of named data; not one byte unassigned.
- **49.4 %** of the instructions commented, 691 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The three planets, with their maps and the solution: [THE PLANETS](docs/THE-PLANETS.md).
- The tape that does not start, the record that spoils the music and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/ComandoTracer-disassembly/>
(in Spanish: <https://antxiko.github.io/ComandoTracer-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `tracer.tsx` (sha1 `ad3b96b8...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
