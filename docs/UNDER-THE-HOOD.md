# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `dizzyballoon.cas` (25,806 bytes, sha1 `53816ea7540572ff5a5104280acfb3110e537361`):

    make comprueba    # the sha256 of the dump
    make              # trace, listings, the tape rebuilt byte for byte and checks
    make test         # the tests (the game ones need gcc and a Japanese MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes of the game's machine code | 6,240 |
| of them, code | 5,583 |
| and data, named | 657 |
| unidentified bytes | 0 |
| instructions | 2,948 |
| commented instructions | 1,512 (51.3%) |
| routines and labels | 413 |
| lines of BASIC, all explained | 292 |

Besides that there are 8,784 bytes of drawings, texts and sounds, and the sprites of the presentation. With all of it the whole tape is rebuilt.

The game has been written again in Python (`tools/juego.py`), and has run alongside the tape in the demo and the first 25 levels, comparing its memory and the whole screen at every step: **not one difference**. Everything has been measured in our emulator, not on an MSX.

## It fits in 16 KB

The tape holds three pieces of machine code that are loaded **on top of one another**. The first sends the texts and the sounds to the video memory; the second, the drawings; and the third, which is the game, overwrites both.

**The sounds and the menu sheets stay to live in the video memory**, where the sprites would go, because the game uses none. Every time something sounds, it is read from there (0xEF0F).

## A screen with gaps

The board is a copy of the screen in memory, with 32 bytes to a row. As the game only takes up 26, **the variables are tucked into the six left over** at the end of each row.

## Talking to BASIC

The machine code runs the play until there is something to tell. Then it notes what it was and returns: pause, give up, dead or out (`partida`, 0xDA00). BASIC looks at it and decides.

## What it shares with Dizzy Ball

[Dizzy Ball](https://antxiko.github.io/DizzyBall-disassembly/) is from the same company, a year earlier. It is another game, but **the points routine is the same**: 111 bytes, with the same instructions in the same order (0xDB00). And the sounds are stored the same way.

## The memory

| Area | What is there |
|---|---|
| 0x8001 | the BASIC program |
| 0xD7A0 | the texts BASIC writes |
| 0xD800-0xD9FF | the keys of the demo |
| 0xDA00-0xEFFF | the code of the game |
| 0xF000-0xF2FF | the board, and the variables in the gaps |
