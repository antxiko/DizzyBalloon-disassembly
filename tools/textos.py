#!/usr/bin/env python3
"""Los textos del juego y sus traducciones.

    textos.py            los saca de la cinta: donde estan y que dicen
    textos.py comprueba  que tools/traducciones.tsv los tiene todos, tal como estan en la cinta

tools/traducciones.tsv: donde, original, espanol, ingles, separados por tabuladores. En las hojas del menu los textos son numeros de
dibujo: 60 el blanco, 61-6A las cifras, 6B-84 las letras.
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import formatos as F  # noqa: E402

SUELTAS = {0x60: " ", 0x85: "(", 0x86: ")", 0x87: "I", 0x88: "!", 0x89: ".", 0x8E: "+", 0x8F: "-", 0x90: "α"}
HOJAS = {"MENU": 0x3800, "KEY": 0x3A80, "SCORE": 0x3D00}


def letra(n):
    if 0x61 <= n <= 0x6A:
        return chr(48 + n - 0x61)
    if 0x6B <= n <= 0x84:
        return chr(65 + n - 0x6B)
    return SUELTAS.get(n, "\0")


def hoja(a):
    """Los letreros de una hoja, en orden de lectura."""
    r = []
    for f in range(20):
        t = "".join(letra(n) for n in F.T(a + 32 * f, 25))
        t = t.replace("PONYINC", "PONY INC")
        r += [x.strip() for x in re.split(r"\0+|   +", t) if re.search(r"[A-Z0-9α]", x)]
    return [x for x in dict.fromkeys(r) if not re.fullmatch(r"\d+|ST(  ST)?", x)]      # las cifras y los ST de las flechas, no


def textos():
    r = [("cargador %d" % n, x) for n, b in ((n, B.texto(b)) for _, n, b in B.lineas(F.CARGADOR)[0])
         for x in re.findall(r'(?:PRINT#1,|A\$=)"([^"]*)"', b)]
    for n, a in HOJAS.items():
        r += [("hoja " + n, x) for x in hoja(a)]
    return r + [("0xD7A0", "".join(map(letra, F.B(0xD7A0, 11)))), ("0xD7B0", "".join(map(letra, F.B(0xD7B0, 10))))]


def tabla():
    with open(os.path.join(AQUI, "traducciones.tsv"), encoding="utf-8") as f:
        return [tuple(l.split("\t")) for l in f.read().split("\n") if l]


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["comprueba"]:
        t = [x for x in tabla() if not x[0].startswith("dibujo")]
        mal = [x[:2] for x in t] != textos() or not all(len(x) == 4 and all(x) for x in tabla())
        print("  %d textos escritos con letras y %d dibujados, %s" % (len(textos()), len(tabla()) - len(t), "FALTAN O SOBRAN" if mal else "todos traducidos"))
        sys.exit(mal)
    for n, t in textos():
        print("%s\t%s" % (n, t))
