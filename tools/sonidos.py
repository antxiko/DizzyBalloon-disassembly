#!/usr/bin/env python3
"""Los sonidos. Los ocho efectos, con los trece bytes que hay en la cinta (0xED80 del primer X); los demas, lo que la cinta ejecutada
escribe en el PSG, con el momento en que lo escribe. A sonido los pasa tools/psg_sintesis.py.

    sonidos.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import jugador  # noqa: E402
from escenas import encendida  # noqa: E402
from juego import RENDIDO, SONIDOS  # noqa: E402
from maquina import CICLOS_CUADRO  # noqa: E402
from partida import Partida  # noqa: E402

CALLADO = [(7, 0xB8), (8, 0), (9, 0), (10, 0)]                         # lo que deja GICINI al empezar cada paso
CUADROS_PASO = 5                                                       # 85 ms a velocidad 2


def efecto(n, nota=None):
    """[(registro, valor)] de un efecto, en el orden en que los escribe 0xEF1D."""
    b = bytearray(F.T(0x3F80 + 16 * n, 13))
    if nota is not None:
        b[10] = nota
    return list(zip(range(13, 0, -1), b))


def efectos():
    r = {}
    for n, nombre in enumerate(SONIDOS):
        c = []
        for k in range(3):                                             # tres veces, separadas
            c += [efecto(n, (0x31, 0x9C, 0x57)[k] if nombre == "rebote" else None)] + [[] for _ in range(CUADROS_PASO - 1)] + [CALLADO] + [[] for _ in range(20)]
        r["efecto_" + nombre] = c, {}
    r["bomba_entera"] = sum(([efecto(3)] + [[] for _ in range(CUADROS_PASO - 1)] for _ in range(34)), []) \
        + sum(([efecto(1)] + [[] for _ in range(CUADROS_PASO - 1)] for _ in range(4)), []) + [CALLADO] + [[] for _ in range(20)], {}
    return r


class Oido:
    def __init__(self, m):
        self.m, self.regs, self.r = m, {}, {}

    def corta(self, nombre=None, cola=0):
        """Lo escrito desde la ultima vez, por cuadros."""
        s, antes = self.m.sonidos(), dict(self.regs)
        for _, k, v in s:
            self.regs[k] = v
        if nombre:
            ini = s[0][0]
            c = [[] for _ in range((self.m.reloj - ini) // CICLOS_CUADRO + 1 + cola)]
            for t, k, v in s:
                c[(t - ini) // CICLOS_CUADRO].append((k, v))
            self.r[nombre] = c, antes


def presentacion():
    """Los dos sonidos de la de Philips: el que se repite mientras cruza la bola y el de la salida."""
    m = Partida(False).m
    o = Oido(m)
    m.arranca()
    m.hasta(2000, tope=60000)
    o.corta()
    m.hasta(3080)
    o.corta("presentacion")
    return o.r


def partida():
    p = encendida(1)
    m, j, o = p.m, p.j, Oido(p.m)
    e = p.guarda()
    o.corta()
    # rendirse: un hombre menos
    v = p.paso(teclas=RENDIDO)
    o.corta()
    m.hasta(1750)
    j.rendido()
    o.corta()
    m.hasta(1210)
    o.corta("hombre_menos", 10)
    p.recupera(e)
    # la partida larga: salir, el premio, la bajada y NICE PLAY!
    menos = o.r
    o = Oido(p.m)
    p.m.sonidos()
    for nivel, teclas, _ in jugador.guardadas()["entera"][:4]:
        for q in jugador.expande(teclas):
            v = p.paso(*q)
        o.corta()
        if nivel == 1:
            m.hasta(1640)
            o.corta("sale_por_el_techo")
            m.hasta(1700)
            o.corta("premio")
            m.hasta(820)
            o.corta()
            m.hasta(950)
            o.corta("sube_de_nivel")
            # se pone al dia al juego escrito otra vez
            _al_dia(p)
        elif nivel == 4:
            m.hasta(1480)
            o.corta()
            m.hasta(1520)
            o.corta("nice_play")
        else:
            p.tras(v)
            o.corta()
    return dict(menos, **o.r)


def _al_dia(p):
    """Lo mismo que Partida.tras tras salir por el techo, sin mirar nada: la maquina ya va por la linea 950."""
    j = p.j
    for n in (0xD8, 0) * 3:
        j.gesto(n)
    for _ in range(2 * j.m[0xF03F] + 20):
        j.premio()
    j.nivel_nuevo()
    j.baja(True)
    for _ in range(21):
        j.baja()
    p.vida()


def final():
    p = encendida(1)
    o = Oido(p.m)
    while p.j.m[0xF03F] > 1:
        p.tras(p.paso(teclas=RENDIDO))
    p.paso(teclas=RENDIDO)
    p.m.hasta(1240)
    o.corta()
    p.m.hasta(1310)
    o.corta("final_de_partida", 5)
    return o.r


def main(d):
    import psg_sintesis as ps
    os.makedirs(d, exist_ok=True)
    q = efectos()
    for f in (presentacion, partida, final):
        q.update(f())
    for n, (c, regs) in q.items():
        assert not ps.sonido_mudo(c), n
        ps.a_mp3(ps.sintetiza(c, 60, regs), os.path.join(d, n + ".mp3"))
        print("%s.mp3 %.1f s, %d escrituras en el PSG" % (n, len(c) / 60, sum(map(len, c))), flush=True)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web")
