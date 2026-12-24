#!/usr/bin/env python3
"""La cinta, desmontada y vuelta a montar.

    monta_cinta.py extrae CARPETA    deja en ella los seis ficheros, sin cabeceras: cargador.bin, total.bin, programa.bin,
                                     pantallas.bin, dibujos.bin y dizzyballoon.bin
    monta_cinta.py monta CARPETA     con esos seis ya REENSAMBLADOS vuelve a montar la cinta y la compara byte a byte

Cada fichero: marca de 8 bytes, cabecera de 16 (diez veces el tipo y seis letras de nombre), marca y contenido. El de un binario
empieza por tres direcciones: donde empieza, donde acaba y donde arranca. El guardado como texto va en bloques de 256 bytes, cada
uno con su marca, y el hueco del ultimo son 0x1A. Cada marca cae en multiplo de 8: lo que falta se rellena con ceros.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402
import formatos as F  # noqa: E402

ARRANQUE = {"total": 0xD000, "pantallas": 0xEE00, "dibujos": 0xEE00, "dizzyballoon": 0xD7A0}
ORDEN = (("cargador", 0xD3, "DB"), ("total", 0xD0, "TOTAL"), ("programa", 0xEA, "DB"), ("pantallas", 0xD0, "X"), ("dibujos", 0xD0, "X"), ("dizzyballoon", 0xD0, "X"))


def monta(t):
    o = b""

    def pon(b):
        nonlocal o
        o += bytes(-len(o) % 8) + cinta.SINCRO + b

    for n, tipo, nombre in ORDEN:
        d = t[n]
        pon(bytes([tipo]) * 10 + nombre.ljust(6).encode("ascii"))
        if tipo == 0xEA:
            d += b"\x1a" * (256 - len(d) % 256)
            for i in range(0, len(d), 256):
                pon(d[i:i + 256])
        elif tipo == 0xD0:
            a = F.ORG[n]
            pon(b"".join(x.to_bytes(2, "little") for x in (a, a + len(d) - 1, ARRANQUE[n])) + d)
        else:
            pon(d + bytes(7))                                          # el programa acaba en nueve ceros: dos son suyos
    return o


def main(orden, carpeta):
    os.makedirs(carpeta, exist_ok=True)
    if orden == "extrae":
        for n, d in F.TROZOS.items():
            with open(os.path.join(carpeta, n + ".bin"), "wb") as g:
                g.write(d)
        return 0
    t = {}
    for n in F.TROZOS:
        with open(os.path.join(carpeta, n + ".bin"), "rb") as g:
            t[n] = g.read()
    m, c = monta(t), F.lee_cinta()
    print("  la cinta: %d bytes montados, %d en %s: %s" % (len(m), len(c), F.CAS, "IGUALES" if m == c else "DISTINTAS"))
    return 0 if m == c else 1


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
