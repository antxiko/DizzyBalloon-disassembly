# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `dizzyballoon.cas` (25.806 bytes, sha1 `53816ea7540572ff5a5104280acfb3110e537361`):

    make comprueba    # el sha256 del volcado
    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS japonesa de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes de código máquina del juego | 6.240 |
| de ellos, código | 5.583 |
| y datos, con nombre | 657 |
| bytes sin identificar | 0 |
| instrucciones | 2.948 |
| instrucciones comentadas | 1.512 (51,3 %) |
| rutinas y etiquetas | 413 |
| líneas de BASIC, todas explicadas | 292 |

Aparte van 8.784 bytes de dibujos, textos y sonidos, y los sprites de la presentación. Con todo ello se vuelve a montar la cinta entera.

El juego está escrito otra vez en Python (`tools/juego.py`), y ha ido a la par que la cinta en la demostración y en los 25 primeros niveles, comparando en cada paso su memoria y toda la pantalla: **ni una diferencia**. Todo está medido en nuestro emulador, no en un MSX.

## Cabe en 16 KB

La cinta trae tres trozos en código máquina que se cargan **uno encima de otro**. El primero sube los textos y los sonidos a la memoria de vídeo; el segundo, los dibujos; y el tercero, que es el juego, los pisa a los dos.

**Los sonidos y las hojas del menú se quedan a vivir en la memoria de vídeo**, en el sitio de los sprites, porque el juego no usa ninguno. Cada vez que suena algo, se lee de allí (0xEF0F).

## Una pantalla con huecos

El tablero es una copia de la pantalla en la memoria, a 32 bytes por fila. Como el juego solo ocupa 26, **las variables van metidas en los seis que sobran** al final de cada fila.

## Hablar con el BASIC

El código máquina lleva la partida hasta que pasa algo que contar. Entonces apunta qué ha sido y vuelve: pausa, rendirse, muerto o ha salido (`partida`, 0xDA00). El BASIC lo mira y decide.

## Lo que comparte con Dizzy Ball

[Dizzy Ball](https://antxiko.github.io/DizzyBall-disassembly/es/) es de la misma casa y un año antes. Es otro juego, pero **la rutina de los puntos es la misma**: 111 bytes, con las mismas instrucciones en el mismo orden (0xDB00). Y los sonidos se guardan igual.

## La memoria

| Zona | Qué hay |
|---|---|
| 0x8001 | el programa en BASIC |
| 0xD7A0 | los textos que escribe el BASIC |
| 0xD800-0xD9FF | las teclas de la demostración |
| 0xDA00-0xEFFF | el código del juego |
| 0xF000-0xF2FF | el tablero, y las variables en los huecos |
