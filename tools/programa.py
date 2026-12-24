#!/usr/bin/env python3
"""Los dos programas en BASIC de la cinta: la presentacion (guardada como la tiene el BASIC en la memoria) y el del juego (guardado
como texto). Lo que hace cada linea, en castellano y en ingles, sale de tools/lineas.tsv.

    programa.py genera       escribe src/cargador.bas y src/programa.bas (el texto) y sus .asm (cada linea con sus bytes y lo que hace)
    programa.py comprueba    que el texto vuelve a dar los bytes, que no hay linea ni variable sin explicar, que cada salto cae en
                             una linea que existe y en que se va cada byte de la cinta
"""
import os
import re
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import formatos as F  # noqa: E402

NOTAS = {}
with open(os.path.join(AQUI, "lineas.tsv"), encoding="utf-8") as _f:
    for _l in _f.read().split("\n"):
        if _l:
            _k, _n, _es, _en = _l.split("\t")
            assert (_k, int(_n)) not in NOTAS, _l
            NOTAS[_k, int(_n)] = (_es, _en)

VARIABLES = {
    "A": ("lo que devuelven las USR; en la demostración, el mando", "what the USRs return; in the demo, the joystick"),
    "A$": ("la tecla pulsada", "the key pressed"),
    "AD": ("la dirección desde donde se cuentan los POKE", "the address the POKEs count from"),
    "AS": ("otra dirección", "another address"),
    "D": ("el mando; en la línea 1100, las bombas", "the joystick; in line 1100, the bombs"),
    "D0": ("nadie la llena", "nobody fills it"), "D1": ("nadie la llena", "nobody fills it"),
    "D2": ("nadie la llena", "nobody fills it"), "D3": ("nadie la llena", "nobody fills it"),
    "DE": ("DEMO: 1 si se ha pedido la demostración", "DEMO: 1 if the demo has been asked for"),
    "I": ("cuentas", "counter"), "J": ("cuentas", "counter"), "K": ("cuentas", "counter"),
    "M": ("los hombres con que se empieza, menos uno", "the men you start with, minus one"),
    "ME": ("MET: los hombres, con el que juega", "MET: the men, including the one playing"),
    "M1$": ("la música de NICE PLAY!", "the NICE PLAY! music"), "M2$": ("lo mismo", "the same"), "M3$": ("lo mismo", "the same"),
    "M4$": ("lo mismo", "the same"), "M5$": ("lo mismo", "the same"), "M6$": ("lo mismo", "the same"), "M7$": ("lo mismo", "the same"),
    "M8$": ("lo mismo", "the same"), "M9$": ("lo mismo", "the same"),
    "PO": ("las bombas que se dan en cada nivel", "the bombs given on each level"),
    "R": ("por qué ha vuelto la partida: 1 pausa, 32 rendirse, 64 muerto, 128 ha salido", "why the game came back: 1 pause, 32 give up, 64 dead, 128 got out"),
    "S": ("el nivel", "the level"), "S0": ("el nivel de antes del elegido", "the level before the chosen one"),
    "SD": ("el número de la velocidad", "the speed number"), "SE": ("1 si el nivel es nuevo", "1 if the level is new"),
    "SP": ("la pausa de cada paso", "the delay of each step"), "SS": ("si toca Dramin", "whether Dramin is due"),
    "T": ("el ladrillo del techo", "the ceiling brick"), "WA": ("nadie la pone a 1", "nobody sets it to 1"),
    "Z0": ("dónde empieza el hombre en la demostración, el byte bajo", "where the man starts in the demo, low byte"), "Z1": ("el alto", "the high one"),
    "Z2": ("dónde empieza el Bokepin, el byte bajo", "where the Bokepin starts, low byte"), "Z3": ("el alto", "the high one"),
    "Z4": ("hacia dónde va", "where it heads"),
}
BLOQUES = {("cargador", 10): "PREPARATIVOS", ("cargador", 70): "LA BOLA", ("cargador", 180): "EL ROTULO: PHILIPS MSX", ("cargador", 760): "LAS RAYAS Y LOS LETREROS",
           ("cargador", 1000): "LA BOLA SE VA", ("cargador", 2000): "LOS SONIDOS", ("cargador", 3080): "A POR EL JUEGO",
           ("programa", 10): "LA CARGA", ("programa", 60): "PREPARATIVOS", ("programa", 90): "EL HILO DE LA PARTIDA", ("programa", 270): "PONER A CERO",
           ("programa", 410): "EL MENU", ("programa", 710): "EMPEZAR LA PARTIDA", ("programa", 770): "PREPARAR LA DEMOSTRACION", ("programa", 820): "SUBIR DE NIVEL",
           ("programa", 870): "PONER EL NIVEL", ("programa", 1080): "EL NIVEL SIGUIENTE", ("programa", 1190): "UN HOMBRE MENOS", ("programa", 1240): "FINAL DE PARTIDA",
           ("programa", 1320): "NICE PLAY!", ("programa", 1560): "HA SALIDO", ("programa", 1720): "RENDIRSE", ("programa", 1760): "LA DEMOSTRACION"}
QUE = {"cargador": "la presentacion de Philips, el primer fichero DB", "programa": "el programa del juego, el segundo fichero DB"}


def lineas(k):
    """[(numero, texto)]"""
    return [(n, B.texto(b)) for _, n, b in B.lineas(F.CARGADOR)[0]] if k == "cargador" else list(F.lineas().items())


def explica(k, n, i):
    """Lo que hace la linea n: i = 0 en castellano, 1 en ingles."""
    return NOTAS.get((k, n), ("", ""))[i]


def saltos(t):
    """Las lineas a las que salta una linea."""
    t = re.sub(r'"[^"]*"', '""', t)
    if t.startswith("REM"):
        return []
    r = []
    for x in re.findall(r"(?:GOTO|GOSUB|THEN|ELSE|RESTORE)\s*(\d+(?:,\d+)*)", t):
        r += [int(n) for n in x.split(",")]
    return r


def variables(t):
    """Los nombres de variable de una linea del juego, como los ve el BASIC: dos letras y el signo."""
    t = re.sub(r"&H[0-9A-F]+", " ", re.sub(r'"[^"]*"', " ", t))
    t = re.sub(r"DEFUSR\d?|USR\d?", " ", t)
    for p, _ in B.PALABRAS:
        if p.isalpha() or p.endswith("$"):
            t = t.replace(p, " ")
    return {n[:2] + s for n, s in re.findall(r"([A-Z][A-Z0-9]*)(\$?)", t)}


def llano(s):
    """Sin tildes, para el listado."""
    return "".join(c for c in unicodedata.normalize("NFD", s) if ord(c) < 0x80)


def genera():
    src = os.path.join(F.RAIZ, "src")
    for k in QUE:
        ls = lineas(k)
        with open(os.path.join(src, k + ".bas"), "w", encoding="utf-8", newline="\n") as f:
            f.write("".join("%d %s\n" % x for x in ls))
        o = ["; Dizzy Balloon (Pony Inc., 1985) para MSX, en cinta: %s, %d lineas" % (QUE[k], len(ls)),
             "; El mismo programa, solo en texto: src/%s.bas" % k, "; Generado por tools/programa.py", ";"]
        if k == "programa":
            o += ["; Guardado como texto (SAVE con ,A): cada linea acaba en 0x0D y 0x0A.", ";", "; LAS VARIABLES (el BASIC solo mira las dos primeras letras)"]
            o += [";   %-4s %s" % (v, llano(x[0])) for v, x in sorted(VARIABLES.items())]
        else:
            o += ["; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0.", "", "\torg 0%04xh" % B.INICIO]
        o.append("")
        if k == "cargador":
            todas, fin = B.lineas(F.CARGADOR)
            for a, n, b in todas:
                if (k, n) in BLOQUES:
                    o += ["", "; ===== %s =====" % BLOQUES[k, n]]
                o += ["; %s" % llano(explica(k, n, 0)), "l%d:\tdefw l%d_fin,%d\t\t;%04x   %d" % (n, n, n, a, n)]
                for i, f, t in B.ordenes(b):
                    for j in range(i, f, 24):
                        o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[j:min(f, j + 24)]), a + 4 + j, "   " + t if j == i else ""))
                o += ["\tdefb 000h", "l%d_fin:" % n]
            o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin, ""]
        else:
            a = 0
            for n, t in ls:
                if (k, n) in BLOQUES:
                    o += ["", "; ===== %s =====" % BLOQUES[k, n]]
                o += ["", "; %d %s" % (n, t), ";     %s" % llano(explica(k, n, 0))]
                b = ("%d %s\r\n" % (n, t)).encode("ascii")
                for j in range(0, len(b), 24):
                    o.append("\tdefb %s\t;%04x" % (",".join("0%02xh" % x for x in b[j:j + 24]), a + j))
                a += len(b)
            o.append("")
        with open(os.path.join(src, k + ".asm"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(o))
        print("  src/%s.bas: %d lineas; src/%s.asm: %d renglones" % (k, len(ls), k, len(o)))


def comprueba():
    mal = []
    with open(os.path.join(F.RAIZ, "src", "cargador.bas"), encoding="utf-8") as f:
        if B.programa(f.read()) != F.CARGADOR:
            mal.append("cargador.bas no da los bytes de la cinta")
    with open(os.path.join(F.RAIZ, "src", "programa.bas"), encoding="utf-8") as f:
        if f.read().replace("\n", "\r\n").encode("ascii") != F.TEXTO:
            mal.append("programa.bas no da los bytes de la cinta")
    for k in QUE:
        ls = dict(lineas(k))
        mal += ["%s %d sin explicar" % (k, n) for n in ls for i in (0, 1) if not explica(k, n, i)]
        mal += ["nota de una linea que no existe: %s %d" % (k, n) for q, n in NOTAS if q == k and n not in ls]
        s = [(n, d) for n, t in ls.items() for d in saltos(t)]
        mal += ["%s %d salta a la %d, que no existe" % (k, n, d) for n, d in s if d not in ls]
        print("  %s: %d lineas, todas explicadas; %d saltos" % (k, len(ls), len(s)))
    vs = set().union(*(variables(t) for _, t in lineas("programa")))
    mal += ["variable %s sin explicar" % v for v in sorted(vs - set(VARIABLES))] + ["variable %s que no se usa" % v for v in sorted(set(VARIABLES) - vs)]
    print("  variables del juego: %d" % len(vs))
    total, s = len(F.lee_cinta()), {}
    nombres = ("DB, la presentacion en BASIC", "TOTAL, los sprites de la presentacion", "DB, el programa del juego", "X, textos y sonidos", "X, dibujos", "X, codigo maquina")
    for n, f in zip(nombres, F.FICHEROS):
        s[n] = len(f[2])
    bloques = 5 + (len(F.TEXTO) + len(F.FICHEROS[2][3])) // 256
    s["marcas, cabeceras y direcciones"] = 8 * (6 + bloques) + 16 * 6 + 6 * 4
    s["relleno: 0x1A tras el programa"] = len(F.FICHEROS[2][3])
    s["relleno: ceros tras los demas"] = sum(len(f[3]) for f in F.FICHEROS if f[0] != 0xEA)
    for q, v in s.items():
        print("    %-40s %6d" % (q, v))
    print("    %-40s %6d de %d" % ("total", sum(s.values()), total))
    if sum(s.values()) != total or any(any(f[3]) for f in F.FICHEROS if f[0] != 0xEA):
        mal.append("no cuadra el total, o el relleno no son ceros")
    for m in mal:
        print("  MAL: " + m)
    print("  OK: ni una linea ni un byte de la cinta sin explicar" if not mal else "  %d fallos" % len(mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(comprueba() if sys.argv[1:] == ["comprueba"] else genera())
