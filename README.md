# Dizzy Balloon - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Dizzy Balloon** (Pony / Ponyca, 1985) for the MSX, a 25,806-byte tape with 292 lines of BASIC and a 6,240-byte machine code game.

- **100 %** of the binary explained: 5,583 bytes of code and 657 of named data; not one byte unassigned.
- **51.3 %** of the instructions commented, 413 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The first 25 levels, played: [THE LEVELS](docs/THE-LEVELS.md). All 292 lines of BASIC, one by one: [THE BASIC PROGRAMS](docs/THE-PROGRAMS.md).
- The score sheet that lies, the creature hidden in the fireball and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/DizzyBalloon-disassembly/>
(in Spanish: <https://antxiko.github.io/DizzyBalloon-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `dizzyballoon.cas` (sha1 `53816ea7...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
