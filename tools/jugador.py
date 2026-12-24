#!/usr/bin/env python3
"""Quien juega: piensa las teclas con tools/jugador.c y se las da a la cinta ejecutada (tools/partida.py). El azar de verdad no se puede
saber antes: cuando sale otra cosa que la supuesta, se vuelve a pensar. Las partidas que ya ha jugado estan en tools/partidas.json, paso a paso,
y repetirlas da siempre lo mismo: el ordenador emulado se enciende igual cada vez.

    jugador.py HASTA [DESDE]     juega desde el nivel 1 (o 5, o 17, que son los que deja elegir el menu) hasta acabar el nivel HASTA y
                                 guarda las teclas; si ya habia algo jugado, sigue
"""
import ctypes as ct
import json
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from juego import FUERA  # noqa: E402

FUENTE, DLL = os.path.join(AQUI, "jugador.c"), os.path.join(RAIZ, "work", "jugador.dll")
PARTIDAS = os.path.join(AQUI, "partidas.json")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
TAM = 0x320
_d = None


def dll():
    global _d
    if _d is None:
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        _d = ct.CDLL(DLL)
    return _d


def piensa(memoria, semilla=1, ancho=1500, junto=12, tope=400, meta=0):
    """[(disparo, direccion)] y si con ellas sale (o, con meta = 1, lleva el globo arriba)."""
    ct.c_int.in_dll(dll(), "meta").value = meta
    t, s = (ct.c_uint8 * 1500)(), ct.c_int(0)
    n = dll().piensa(bytes(memoria[0xF000:0xF000 + TAM]), ct.c_uint32(semilla), ancho, junto, tope, t, ct.byref(s))
    return [(x >> 4, x & 15) for x in t[:n]], bool(s.value)


def un_paso(memoria, semilla, disparo, direccion):
    """Un paso con la version en C: (la memoria de despues, la semilla de despues, lo que devuelve)."""
    b, z = (ct.c_uint8 * TAM)(*memoria[0xF000:0xF000 + TAM]), ct.c_uint32(semilla)
    r = dll().un_paso(b, ct.byref(z), disparo, direccion)
    return bytes(b), z.value, r


FUERA_DE_CUENTA = {0x1F, 0xDD, 0x9A, 0x9B, 0x9C, 0x9D, 0x9E, 0x9F, 0xBB, 0xBC, 0xFA, 0xFB, 0xFC, 0xFD} | set(range(0x5A, 0x60)) | set(range(0x7A, 0x7E)) | set(range(0x19A, 0x1A0))


def igual(a, b):
    """Las dos memorias, sin lo que la version en C no lleva."""
    return all(a[n] == b[n] for n in range(0x20, 0x2E0) if n not in FUERA_DE_CUENTA)


def juega_nivel(p, dice=None, tope=6000, meta=0):
    """Juega con la partida p hasta que pase algo. Devuelve lo que devuelve el paso y las teclas."""
    j, hechas, semilla = p.j, [], 1
    while len(hechas) < tope:
        techo = [v < 0x20 for v in j.m[0xF021:0xF039]]                 # sin sitio por donde salir, no hace falta mirar tan lejos
        abierto = any(a and b for a, b in zip(techo, techo[1:]))
        plan, sale = piensa(j.m, semilla, tope=400 if abierto or meta else 150, meta=meta)
        if dice:
            dice(len(hechas), len(plan), sale)
        if not plan:
            plan = [(0, 0)]
        elif not sale:
            plan = plan[:max(12, len(plan) // 3)]
        sigue, z = bytearray(j.m), semilla
        for t in plan:
            r, z, _ = un_paso(sigue, z, *t)
            sigue[0xF000:0xF000 + TAM] = r
            v = p.paso(*t)
            hechas.append(t)
            if v is not None:
                return v, hechas
            if meta and j.m[0xF21C] and j.w(0xF2BE) == 0xF21A and t[0] and t[1] and j.w(0xF2BA) < 0xF140:
                return None, hechas
            if not igual(r, j.m[0xF000:0xF300]):
                break
        semilla += 1
    raise RuntimeError("no acaba")


def compacta(t):
    """Una letra por paso: 0-8 la direccion; con el disparo, a-i."""
    return "".join(chr((97 if d else 48) + x) for d, x in t)


def expande(s):
    return [(1, ord(c) - 97) if c >= "a" else (0, ord(c) - 48) for c in s]


def guardadas():
    if not os.path.exists(PARTIDAS):
        return {}
    with open(PARTIDAS, encoding="utf-8") as f:
        return json.load(f)


def guarda(nombre, datos):
    d = guardadas()
    d[nombre] = datos
    with open(PARTIDAS, "w", encoding="utf-8", newline="\n") as f:
        json.dump(d, f, indent=0)


def main(hasta, desde=1):
    import time
    from partida import Partida
    p = Partida()
    p.carga()
    p.parte(0)
    p.corta_demo()
    p.empieza(desde)
    nombre = "entera" if desde == 1 else "desde_%d" % desde
    vidas, t0 = guardadas().get(nombre, []), time.time()
    for _, teclas, v in vidas:                                         # lo que ya esta jugado
        for t in expande(teclas):
            p.paso(*t)
        if not p.tras(v):
            return
    while p.j.m[0xF03E] <= hasta:
        n = p.j.m[0xF03E]
        v, t = juega_nivel(p)
        vidas.append([n, compacta(t), v])
        print("nivel %d: %d pasos, %s; %d puntos, %d hombres, %d bombas; %.0f s" % (
            n, len(t), "sale" if v & FUERA else "muere", p.j.w(0xF03A) * 10, p.j.m[0xF03F], p.j.m[0xF2DF], time.time() - t0), flush=True)
        guarda(nombre, vidas)
        if not p.tras(v):
            print("fin de la partida", p.j.w(0xF03A) * 10)
            break


if __name__ == "__main__":
    main(*map(int, sys.argv[1:]))
