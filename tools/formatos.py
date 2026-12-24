#!/usr/bin/env python3
"""La cinta, abierta: seis ficheros y lo que dejan en la memoria.

    DB      BASIC, desde 0x8001: la presentacion de Philips. Al acabar hace RUN"CAS:"
    TOTAL   0xD000-0xD300: los sprites de la presentacion y la rutina que los sube (0xD100)
    DB      BASIC guardado como texto: el programa del juego
    X       0xE5B0-0xEFFF: los textos del menu y los sonidos. Van a la VRAM desde la rutina de 0xEE00
    X       0xD800-0xEFFF: los dibujos. Van a la VRAM desde la rutina de 0xEE00
    X       0xD7A0-0xEFFF: el codigo maquina del juego. Se queda en la memoria
Los tres X entran uno encima de otro: los dos primeros ya no hacen falta cuando llega el siguiente.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAS = "dizzyballoon.cas"
BASIC = 0x8001
ORG = {"total": 0xD000, "pantallas": 0xE5B0, "dibujos": 0xD800, "dizzyballoon": 0xD7A0}


def lee_cinta():
    with open(os.path.join(RAIZ, CAS), "rb") as f:
        return f.read()


def ficheros(d=None):
    """[(tipo, nombre, datos, relleno, (carga, fin, arranque) o None)] en el orden de la cinta."""
    bs, r, k = [b for _, b in cinta.bloques(d if d is not None else lee_cinta())], [], 0
    while k < len(bs):
        tipo, nombre = bs[k][0], bs[k][10:16].decode("ascii").rstrip()
        assert len(bs[k]) == 16 and len(set(bs[k][:10])) == 1, k
        k += 1
        if tipo == 0xEA:                                               # texto, en bloques de 256 hasta el que trae el 0x1A
            t = b""
            while True:
                t += bs[k]
                k += 1
                if b"\x1a" in bs[k - 1]:
                    break
            n = t.index(b"\x1a")
            r.append((tipo, nombre, t[:n], t[n:], None))
            continue
        c = bs[k]
        k += 1
        if tipo == 0xD0:
            a, f, e = (c[i] | c[i + 1] << 8 for i in (0, 2, 4))
            r.append((tipo, nombre, c[6:7 + f - a], c[7 + f - a:], (a, f, e)))
        else:
            a = 0
            while c[a] | c[a + 1] << 8:
                a = (c[a] | c[a + 1] << 8) - BASIC
            r.append((tipo, nombre, c[:a + 2], c[a + 2:], None))
    return r


FICHEROS = ficheros()
CARGADOR, TOTAL, TEXTO, PANTALLAS, DIBUJOS, JUEGO = (f[2] for f in FICHEROS)
TROZOS = {"cargador": CARGADOR, "total": TOTAL, "programa": TEXTO, "pantallas": PANTALLAS, "dibujos": DIBUJOS, "dizzyballoon": JUEGO}


def B(a, n=1):
    """n bytes del codigo maquina del juego."""
    return JUEGO[a - 0xD7A0:a - 0xD7A0 + n]


def D(a, n=1):
    """n bytes de los dibujos."""
    return DIBUJOS[a - 0xD800:a - 0xD800 + n]


def T(a, n=1):
    """n bytes de los textos y los sonidos, por la direccion de la VRAM donde acaban (0x3800-0x3FFF)."""
    return PANTALLAS[a - 0x3800 + 0x50:a - 0x3800 + 0x50 + n]


def lineas():
    """{numero: texto} del programa del juego."""
    return {int(n): t for n, _, t in (l.partition(" ") for l in TEXTO.decode("ascii").split("\r\n") if l)}
