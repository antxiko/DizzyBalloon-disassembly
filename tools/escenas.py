#!/usr/bin/env python3
"""Los GIF. Cada imagen la dibuja tools/juego.py con los dibujos de la cinta; la cinta ejecutada (tools/partida.py) da el tiempo y comprueba
que las dos pantallas son iguales punto por punto: si una no lo es, falla. Las teclas de la partida larga estan en tools/partidas.json.

    escenas.py CARPETA [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import jugador  # noqa: E402
import vdp  # noqa: E402
from imagenes import imagen  # noqa: E402
from juego import FUERA, MUERTO, PAUSA, RENDIDO  # noqa: E402
from partida import Partida  # noqa: E402

ESCENAS = {}


def escena(f):
    ESCENAS[f.__name__] = f
    return f


def graba(p, ruta, zona=None, n=1, cola=0.0, desde=0):
    """Las imagenes apuntadas, cada una lo que dura hasta la siguiente. zona: solo ese trozo, ampliado n veces."""
    from PIL import Image
    v = [q for q in p.fotos if q[0] >= desde] + [(p.segundos() + cola, None)]
    g = vdp.Gif(1000.0)
    for (t, i), (t2, _) in zip(v, v[1:]):
        im = imagen(i)
        if zona:
            im = im.crop(zona)
        if n > 1:
            im = im.resize((im.width * n, im.height * n), Image.NEAREST)
        g.pon(im, t2 - t)
    g.guarda(ruta)
    print("%-24s %4d imagenes, %5.1f s, %d KB; %d cotejos" % (os.path.basename(ruta), len(g), sum(g.durs) / 1000, os.path.getsize(ruta) // 1024, p.cotejos), flush=True)


def encendida(nivel=1):
    """Una partida recien empezada desde el menu: nivel 1, 5 o 17."""
    p = Partida()
    p.carga()
    p.parte(0)
    p.corta_demo()
    if nivel:
        p.empieza(nivel)
    return p


def en_el_nivel(n):
    """La partida larga, repetida hasta que empieza el nivel n por primera vez."""
    p = encendida(1)
    for nivel, teclas, _ in jugador.guardadas()["entera"]:
        if nivel == n:
            return p
        for t in jugador.expande(teclas):
            v = p.paso(*t)
        p.tras(v)
    raise KeyError(n)


def empieza_a_grabar(p):
    p.fotos = []
    p.mira()


def causa(p):
    """Que hay encima del hombre cuando muere."""
    a = p.j.w(0xF2BA)
    q = [p.j.m[a + k] for k in (0, 1, 32, 33)]
    for v in q:
        if v & 0xF0 == 0x10:
            return "charco" if v >= 0x14 else "explosion"
    for v in q:
        if v >> 4 in (5, 7, 8, 9):
            return {5: "dramin", 7: "bokepin", 8: "gyolon", 9: "fireball"}[v >> 4]
    return "aplastado"


def busca_muerte(p, que, tope=900):
    """Andando un poco y esperando quieto, hasta que lo mate eso. Devuelve las teclas."""
    e = p.guarda()
    for espera in (0, 60, 150, 300):
        for d in (0, 3, 7):
            for k in (0, 4, 8, 12, 16):
                if not d and k:
                    continue
                p.recupera(e)
                t = [(0, 0)] * espera + [(0, d)] * k
                t += [(0, 0)] * (tope - len(t))
                for i, q in enumerate(t):
                    if p.paso(*q):
                        break
                if p.j.m[0xF01A] & MUERTO and causa(p) == que:
                    p.recupera(e)
                    return t[:i + 1]
    raise RuntimeError("no lo mata " + que)


# ------------------------------------------------------------ la presentacion y la demostracion
@escena
def presentacion(d):
    """La de Philips, en la cinta ejecutada: es la unica que no se dibuja aparte. Diez imagenes por segundo."""
    p = Partida()
    m = p.m
    m.arranca()
    m.hasta(65, tope=60000)
    p.fotos = []
    m._para[1000] = m._para[3080] = 1
    while True:
        p.fotos.append((p.segundos(), m.indices()))
        m.d.corre(6)
        if m._parado.value == 1000:
            m._para[1000] = 0
            imagen(m.indices()).save(d + "presentacion.png")
        elif m._parado.value == 3080:
            break
    m._para[3080] = 0
    graba(p, d + "presentacion.gif")


@escena
def demo(d):
    p = Partida()
    p.carga()
    p.fotos = []
    p.demo()
    graba(p, d + "demo.gif")


@escena
def menus(d):
    """El menu, las teclas, los puntos y la velocidad, con sus teclas."""
    p = encendida(0)
    m, j = p.m, p.j
    empieza_a_grabar(p)
    m.cuadros(60)
    for t, k in (("5", 1), ("6", 2)):
        p.tecla(t, 590)
        j.hoja(k)
        p.mira()
        m.cuadros(180)
        m.hasta(600)
        m.pulsa("a")
        m.hasta(610)
        m.pulsa()
        p.al_menu()
        m.cuadros(60)
    p.tecla("4", 630)
    j.pregunta_velocidad()
    p.mira()
    m.cuadros(90)
    m.hasta(640)
    m.pulsa("1")
    m.hasta(470)
    m.pulsa()
    j.velocidad(1)
    p.mira()
    m.cuadros(120)
    graba(p, d + "menus.gif")


# ------------------------------------------------------------ la partida larga
@escena
def niveles(d):
    """Un GIF por nivel, del primer paso a la entrada en el siguiente: del 1 al 16, de la partida que empieza en el 1; del 17 al 25, de la
    que empieza en el 17. Si en un nivel ha perdido un hombre, el GIF es el de la vez que sale."""
    for nombre, desde, hasta in (("entera", 1, 16), ("desde_17", 17, 25)):
        p = encendida(desde)
        for nivel, teclas, fin in jugador.guardadas()[nombre]:
            if nivel > hasta:
                break
            p.fotos = None
            if fin & FUERA:
                empieza_a_grabar(p)
            for t in jugador.expande(teclas):
                v = p.paso(*t)
            p.tras(v)
            if fin & FUERA:
                graba(p, d + "nivel_%02d.gif" % nivel)


# ------------------------------------------------------------ las maneras de perder un hombre
def _muerte(d, p, que, zona=None):
    t = busca_muerte(p, que)
    for q in t[:-40]:
        p.paso(*q)
    empieza_a_grabar(p)
    for q in t[-40:]:
        v = p.paso(*q)
    p.tras(v)
    graba(p, d + "muerte_%s.gif" % que)


@escena
def muerte_bokepin(d):
    _muerte(d, encendida(1), "bokepin")


@escena
def muerte_dramin(d):
    """Hay que ponerse a su altura: lo que mata de Dramin es el charco del huevo."""
    _muerte(d, encendida(5), "charco")


@escena
def muerte_fireball(d):
    _muerte(d, en_el_nivel(2), "fireball")


@escena
def muerte_gyolon(d):
    _muerte(d, en_el_nivel(4), "gyolon")


@escena
def muerte_explosion(d):
    p = encendida(1)
    empieza_a_grabar(p)
    for q in [(0, 0)] * 5 + [(0, 5)] + [(0, 0)] * 80:
        v = p.paso(*q)
        if v:
            break
    assert v & MUERTO and causa(p) == "explosion", causa(p)
    p.tras(v)
    graba(p, d + "muerte_explosion.gif")


@escena
def rendirse(d):
    p = encendida(1)
    empieza_a_grabar(p)
    for q in [(0, 0)] * 8 + [(0, 3)] * 4:
        p.paso(*q)
    p.tras(p.paso(teclas=RENDIDO))
    graba(p, d + "rendirse.gif")


def _final(d, p, nombre, listo):
    """Se rinde hasta quedarse con un hombre, espera a que salga lo que se quiere ver y se rinde otra vez."""
    while p.j.m[0xF03F] > 1:
        p.tras(p.paso(teclas=RENDIDO))
    e = p.guarda()
    for k in range(12):
        p.recupera(e)
        t = [(0, 3 if k & 1 else 7)] * (3 * k)
        i = seguidos = 0
        while i < 900 and seguidos < 35:                               # que lleve un rato a la vista
            if p.paso(*(t[i] if i < len(t) else (0, 0))):
                break
            i += 1
            seguidos = seguidos + 1 if listo(p.j) else 0
        if seguidos == 35:
            break
    else:
        raise RuntimeError("no sale")
    p.recupera(e)
    for n in range(i):
        if n == i - 25:
            empieza_a_grabar(p)
        p.paso(*(t[n] if n < len(t) else (0, 0)))
    v = p.paso(teclas=RENDIDO)
    p.tras(v)
    imagen(p.fotos[-1][1]).save(d + nombre + ".png")                   # las caras
    p.parte(0)
    for _ in range(12):
        p.paso()
    graba(p, d + nombre + ".gif")


@escena
def final_fireball(d):
    _final(d, en_el_nivel(2), "final_fireball", lambda j: j.m[0xF11C] and j.m[0xF1DC] and j.m[0xF1FC])


@escena
def final_gyolon(d):
    _final(d, en_el_nivel(4), "final_gyolon", lambda j: j.m[0xF1BC] and j.m[0xF1DC])


@escena
def final_dramin(d):
    _final(d, encendida(5), "final_dramin", lambda j: j.m[0xF17C] and j.m[0xF1DC])


# ------------------------------------------------------------ lo que se puede hacer, de cerca
ABAJO = (40, 88, 168, 184)                                             # el trozo del centro, abajo


def _guion(d, nombre, teclas, zona=ABAJO, n=3, p=None):
    p = p or encendida(1)
    p.paso()
    empieza_a_grabar(p)
    for q in teclas:
        v = p.paso(*q)
        assert v is None, (nombre, v)
    graba(p, d + nombre + ".gif", zona, n)


@escena
def anda(d):
    _guion(d, "anda", [(0, 0)] * 3 + [(0, 3)] * 8 + [(0, 0)] * 2 + [(0, 7)] * 14 + [(0, 0)] * 2 + [(0, 3)] * 6 + [(0, 0)] * 3)


@escena
def salta_corto(d):
    """Parado, sin empujar antes la palanca: cinco pasos. Hacia arriba, a la derecha y a la izquierda."""
    _guion(d, "salta_corto", [(0, 0)] * 3 + sum(([(0, s)] + [(0, 0)] * 13 for s in (1, 2, 8)), []), (40, 88, 168, 184), 3)


@escena
def salta_largo(d):
    """Con la palanca ya empujada en el paso de antes: diez pasos, el doble de alto y de largo."""
    _guion(d, "salta_largo", [(0, 0)] * 3 + [(0, 3), (0, 3), (0, 0), (0, 0)] + [(0, 7), (0, 7), (0, 7)] + [(0, 8)] + [(0, 0)] * 14 + [(0, 3)] * 3 + [(0, 2)] + [(0, 0)] * 14, (24, 72, 184, 184), 3)


@escena
def pausa(d):
    p = encendida(1)
    empieza_a_grabar(p)
    for _ in range(10):
        p.paso()
    p.tras(p.paso(teclas=PAUSA))
    for _ in range(10):
        p.paso()
    graba(p, d + "pausa.gif")


TABLERO = (0, 0, 208, 192)


@escena
def bomba_debajo(d):
    """Abajo: la bomba queda debajo del hombre, que se quita de encima; al no matar a nadie deja una seta, y se sube a ella."""
    _guion(d, "bomba_debajo", [(0, 0)] * 2 + [(0, 5)] + [(0, 0)] * 3 + [(0, 3)] * 9 + [(0, 0)] * 24 + [(0, 7)] * 5 + [(0, 8)] + [(0, 0)] * 14, (24, 40, 200, 192), 2)


@escena
def bomba_arriba(d):
    """Disparo: la bomba sube, cae y estalla. Tambien deja una seta."""
    _guion(d, "bomba_arriba", [(0, 0)] * 3 + [(1, 0)] + [(0, 0)] * 2 + [(0, 3)] * 9 + [(0, 0)] * 22, (24, 40, 200, 192), 2)


def _trozos(cuando, antes, despues, nombre, d, cual=0, zona=TABLERO, n=2):
    """De la partida larga: el momento numero `cual` en que cuando(j de antes, j de ahora), con los pasos de alrededor."""
    p, visto = encendida(1), 0
    for nivel, teclas, _ in jugador.guardadas()["entera"]:
        t = jugador.expande(teclas)
        e = p.guarda()
        for i, q in enumerate(t):
            previa = p.j.copia()
            v = p.paso(*q)
            if cuando(previa, p.j) and i >= antes and i + despues < len(t):
                visto += 1
                if visto > cual:
                    p.recupera(e)
                    for q in t[:i - antes]:
                        p.paso(*q)
                    empieza_a_grabar(p)
                    for q in t[i - antes:i + despues]:
                        p.paso(*q)
                    return graba(p, d + nombre + ".gif", zona, n)
        p.tras(v)
    raise RuntimeError("no sale en la partida: " + nombre)


@escena
def en_la_cabeza(d):
    """La bomba apoyada en un bicho: 200 puntos mas."""
    _trozos(lambda a, b: b.w(0xF03A) - a.w(0xF03A) == 20, 30, 25, "en_la_cabeza", d)


@escena
def globo(d):
    """Encima de la flor, abajo: sale el globo. Y montado en el, disparo y direccion para llevarlo. Partida aparte, en el nivel 1."""
    p = encendida(1)
    t = jugador.expande(jugador.guardadas()["globo"][0][1])
    e = p.guarda()
    for i, q in enumerate(t):
        p.paso(*q)
        if p.j.m[0xF21C]:
            break
    p.recupera(e)
    for q in t[:i - 25]:
        p.paso(*q)
    empieza_a_grabar(p)
    for q in t[i - 25:]:
        if p.paso(*q) is not None:
            break
    graba(p, d + "globo.gif", TABLERO, 2)


@escena
def empuja(d):
    """MEMORIA CAMBIADA: el Bokepin se pone a mano, andando por el suelo hacia el hombre. Lo empuja hasta la pared y ahi lo mata."""
    p = encendida(1)
    p.paso()
    for a in (0xF1DE, 0xF1FE):
        p.pon(a, 255, 0)
    p.pon(p.j.w(0xF1FA), 1, 1)
    p.pon(p.j.w(0xF1FA) + 32, 1, 1)
    p.pon(p.j.w(0xF1DA), 1, 1)
    p.pon(p.j.w(0xF1DA) + 32, 1, 1)
    p.pon(0xF1FC, 0)
    p.pon(0xF1DA, 0xA4, 0xF2, 0x71, 3)
    p.paso()
    p.paso()
    empieza_a_grabar(p)
    while True:
        v = p.paso()
        if v is not None:
            break
    p.tras(v)
    graba(p, d + "empuja.gif", (0, 100, 208, 192), 2)


@escena
def planta(d):
    """Un cascote que llega al suelo: brote, capullo, flor, y se marchita. 64 pasos cada cosa."""
    p = encendida(1)
    t = jugador.expande(jugador.guardadas()["globo"][0][1])
    e, c = p.guarda(), None
    t += [(0, 0)] * 200
    for i, q in enumerate(t):
        if p.paso(*q) is not None:
            break
        if c is None:
            c = next((x for x in range(1, 25, 2) if p.j.m[0xF2C0 + x] == 0xA3), None)
            ini = i
        elif p.j.m[0xF2C0 + c] < 3:
            break
    print("columna", c, "del paso", ini, "al", i, "%02X" % p.j.m[0xF2C0 + (c or 1)])
    p.recupera(e)
    for q in t[:ini - 12]:
        p.paso(*q)
    empieza_a_grabar(p)
    for q in t[ini - 12:i]:
        p.paso(*q)
    x = max(0, 8 * c - 40)
    graba(p, d + "planta.gif", (x, 120, x + 96, 192), 4)


@escena
def huevo(d):
    """Dramin pone, el huevo cae, se raja y se rompe, y el charco crece."""
    p = encendida(5)
    e = p.guarda()
    for espera in range(0, 200, 8):
        for q in (3, 7):
            p.recupera(e)
            t = [(0, 0)] * espera + [(0, q)] * 14 + [(0, 0)] * 200
            ini = None
            for i, k in enumerate(t):
                if p.paso(*k) is not None:
                    break
                if p.j.m[0xF13D] == 4 and ini is None:
                    ini = i
                if ini is not None and p.j.m[0xF13D] == 0:
                    p.recupera(e)
                    for k in t[:max(0, ini - 10)]:
                        p.paso(*k)
                    empieza_a_grabar(p)
                    for k in t[max(0, ini - 10):i + 4]:
                        if p.paso(*k) is not None:
                            break
                    else:
                        return graba(p, d + "huevo.gif", TABLERO, 2)
                    p.fotos = None
                    break
    raise RuntimeError("no sale")


@escena
def nice_play(d):
    """Al pasar el nivel 4: los corazones, las flores y la musica."""
    p = en_el_nivel(4)
    t = next(t for n, t, _ in jugador.guardadas()["entera"] if n == 4)
    for q in jugador.expande(t):
        v = p.paso(*q)
    empieza_a_grabar(p)
    p.tras(v)
    graba(p, d + "nice_play.gif")


@escena
def animaciones(d):
    """Cada bicho y cada cosa en su sitio, con los dibujos que le va poniendo el juego y lo que dura cada uno (un paso, a velocidad 2)."""
    from imagenes import amplia, losetas
    p = encendida(1)
    t0 = p.segundos()
    for _ in range(40):
        p.paso()
    dura = (p.segundos() - t0) / 40
    print("un paso, a velocidad 2: %.1f ms" % (1000 * dura))
    r = range(63, -1, -1)                                              # el reloj baja
    par = lambda t: t & 62                                             # noqa: E731  en los pasos impares no cambia
    q = {"bokepin": (0, [0xA4 if not par(t) & 2 else 0xA0 if not par(t) & 4 else 0xA8 for t in r]),
         "gyolon": (0, [0xB8 if not par(t) & 4 else 0xB4 if not par(t) & 8 else 0xBC for t in r]),
         "flatter": (0, [{0: 0x50, 2: 0x58}.get(t & 3, 0x54) for t in r]),
         "dramin": (0, [0xCC if not par(t) & 2 else 0xC8 if not par(t) & 4 else 0xD0 for t in r]),
         "fireball": (1, [0xD0 if t & 1 else 0xCC for t in r]),
         "bomba": (0, [0x20 + 4 * k for k in range(8, -1, -1) for _ in range(4)]),
         "huevo": (0, [k for k in (0x44, 0x48, 0x4C) for _ in range(8)])}
    for n, (tercio, v) in q.items():
        g = vdp.Gif(1000 * dura)
        for l in v:
            g.pon(amplia(losetas(tercio, [[l, l + 1], [l + 2, l + 3]]), 4))
        g.guarda(d + "anim_" + n + ".gif")
        print("anim_%s.gif, %d imagenes" % (n, len(g)))
    for n, v in (("charco", [(2, [[0x9A + k, 0x9A + k]] * 2) for k in (0, 1)]),
                 ("planta", [(2, [[0x60, 0x60], [0xE4, 0xE5]]), (2, [[0xE0, 0xE1], [0xE2, 0xE3]]), (2, [[0xDC, 0xDD], [0xDE, 0xDF]]), (2, [[0xD8, 0xD9], [0xDA, 0xDB]])])):
        g = vdp.Gif(1000 * dura * (64 if n == "planta" else 1))
        for t, f in v:
            g.pon(amplia(losetas(t, f), 4))
        g.guarda(d + "anim_" + n + ".gif")
        print("anim_%s.gif, %d imagenes" % (n, len(g)))


def main(d, *cuales):
    d = os.path.join(d, "")
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        ESCENAS[n](d)


if __name__ == "__main__":
    main(*(sys.argv[1:] or ["work/web"]))
