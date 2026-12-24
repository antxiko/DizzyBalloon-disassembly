# Dizzy Balloon - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Dizzy Balloon** (Pony / Ponyca, 1985) para MSX, una cinta de 25.806 bytes con 292 líneas de BASIC y un juego de 6.240 bytes en código máquina.

- **100 %** del binario explicado: 5.583 bytes de código y 657 de datos con nombre; ni un byte sin asignar.
- **51,3 %** de las instrucciones comentadas, 413 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los primeros 25 niveles, jugados: [LOS NIVELES](docs/es/LOS-NIVELES.md). Las 292 líneas de BASIC, una a una: [LOS PROGRAMAS EN BASIC](docs/es/LOS-PROGRAMAS.md).
- La hoja de puntos que miente, el bicho escondido en la bola de fuego y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/DizzyBalloon-disassembly/es/>
(en inglés: <https://antxiko.github.io/DizzyBalloon-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `dizzyballoon.cas` (sha1 `53816ea7...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
