#!/usr/bin/env python3
"""La cinta ejecutada (tools/maquina.py) y el juego escrito otra vez (tools/juego.py), a la vez: en cada paso, y en cada cosa que hace
el programa en BASIC entre paso y paso, se comparan la tabla de nombres, la memoria del juego y los 256 x 192 puntos. Si algo no
coincide, Distinta. Los numeros al azar de la partida (el registro R) se le preguntan a la maquina.

Donde se para, del listado: 0xDA00 empieza un paso; 0xDAF6 ha salido un numero al azar; 0xDABA el paso esta pintado; 0xDAA8 y 0xDAB9
vuelve al BASIC con algo; 0xDA1D se ha acabado el guion.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from juego import FUERA, MUERTO, PAUSA, RENDIDO, Juego  # noqa: E402
from maquina import CICLOS_CUADRO, Maquina  # noqa: E402

DIRECCION = {0: (), 1: ("arriba",), 2: ("arriba", "derecha"), 3: ("derecha",), 4: ("abajo", "derecha"), 5: ("abajo",), 6: ("abajo", "izquierda"),
             7: ("izquierda",), 8: ("arriba", "izquierda")}


class Distinta(Exception):
    pass


class Partida:
    def __init__(self, coteja=True, **maquina):
        self.m = Maquina(**maquina)
        self.j = Juego(azar=self._azar)
        self.azares = []
        self.coteja, self.cotejos, self.fotos, self.pasos = coteja, 0, None, 0

    def _azar(self, _):
        return self.azares.pop(0)

    def segundos(self):
        return self.m.reloj / CICLOS_CUADRO / 60

    def mira(self, memoria=False):
        """Compara, y apunta la imagen (la dibujada desde la cinta) con el momento en que la maquina la tiene pintada."""
        m, j = self.m, self.j
        if self.coteja:
            v = bytes(m.vram[0x1800:0x1B00])
            k = [n for n in range(768) if v[n] != j.nom[n]]
            if k:
                raise Distinta("paso %d, PC %04X, linea %d: %d casillas; la primera (%d,%d): %02X y no %02X" % (
                    self.pasos, m.z.pc, m.w(0xF41C), len(k), k[0] % 32, k[0] // 32, j.nom[k[0]], v[k[0]]))
            if memoria:
                a = bytes(m.mem[0xF000:0xF300])
                k = [n for n in range(768) if a[n] != j.m[0xF000 + n]]
                if k:
                    raise Distinta("paso %d, PC %04X: " % (self.pasos, m.z.pc) + ", ".join("%04X es %02X y sale %02X" % (0xF000 + n, a[n], j.m[0xF000 + n]) for n in k[:12]))
            self.cotejos += 1
        if self.fotos is not None:
            i = j.indices()
            if self.coteja and i != m.indices():
                raise Distinta("paso %d: las casillas coinciden y los puntos no" % self.pasos)
            self.fotos.append((self.segundos(), i))

    # ------------------------------------------------------------ de encender a la demostracion
    def carga(self):
        """CLOAD, RUN, la presentacion y la carga del juego, hasta la linea 90."""
        m, j = self.m, self.j
        m.arranca()
        m.hasta(3080, tope=60000)
        m.hasta(20)
        m.hasta(40)                                                    # aqui el programa ya es el del juego
        m.hasta(90)
        j.arranca()
        for a in range(0xF2E0, 0xF300):                                # lo que nadie ha escrito todavia
            j.m[a] = m.mem[a]
        self.mira(True)

    def parte(self, k):
        """Prepara una de las cuatro partes de la demostracion."""
        self.m.hasta_pc(0xDA00)
        self.j.parte(k)
        self.mira(True)

    def paso(self, disparo=0, direccion=0, teclas=0):
        """Un paso con esas teclas (en la demostracion, el disparo la corta). Devuelve lo que ha pasado: None si se sigue."""
        m, j = self.m, self.j
        self.pasos += 1
        if m.z.pc != 0xDA00:
            m.hasta_pc(0xDA00)
        demo = m.mem[0xF0DA] >= 3
        m.pulsa(*DIRECCION[direccion] + (("espacio",) if disparo else ()) + (("esc",) if teclas & PAUSA else ()) + (("return",) if teclas & RENDIDO else ()))
        j.m[0xD700:0xD7A0] = bytes(m.mem[0xD700:0xD7A0])
        del self.azares[:]
        while True:
            q = m.hasta_pc(0xDAF6, 0xDABA, 0xDAA8, 0xDAB9, 0xDA1D)
            if q == 0xDAF6:
                self.azares.append(m.z.a)
            elif q != 0xDA1D or not m.z.f & 1:                         # en 0xDA1D solo vuelve sin acarreo
                break
        r = j.paso(disparo, direccion, teclas, 0 if demo and disparo else None)
        m.pulsa()
        self.mira(True)
        return r

    def demo(self, pasos=None, partes=4):
        """La demostracion entera, o hasta esos pasos. Devuelve [(por que se acaba, pasos)] de cada parte."""
        r, n = [], 0
        for k in range(partes):
            self.parte(k)
            q = 0
            while True:
                if pasos is not None and n >= pasos:
                    return r
                v = self.paso()
                n, q = n + 1, q + 1
                if v is not None:
                    break
            r.append((v, q))
            if k == 1 and self.j.w(0xF2FA) & 255 == 0xEC:              # 1810
                self.corazones()
        return r

    def corta_demo(self):
        """El espacio, y al menu."""
        self.paso(disparo=1)
        self.m.pulsa()
        self.al_menu()

    def al_menu(self):
        self.m.hasta(470)
        self.j.menu()
        self.mira()

    # ------------------------------------------------------------ el menu
    def tecla(self, t, linea):
        self.m.hasta(480, 590, 640)
        self.m.pulsa(t)
        self.m.hasta(linea)
        self.m.pulsa()

    def empieza(self, nivel=1):
        """1, 5 o 17: elige el nivel y llega hasta el primer paso."""
        s0 = nivel - 1
        self.tecla({1: "1", 5: "2", 17: "3"}[nivel], 710)
        self.m.hasta(100)
        self.j.empieza(s0)
        self.mira()
        self.nivel()

    def nivel(self):
        """100 a 160: el nivel siguiente."""
        m, j = self.m, self.j
        m.hasta(110)
        j.nivel_nuevo()
        self.mira()
        self.baja()
        self.vida()

    def baja(self):
        m, j = self.m, self.j
        m.hasta_pc(0xEE6D)
        j.baja(True)
        self.mira()
        for _ in range(21):
            m.hasta_pc(0xEE6D)
            j.baja()
            self.mira()

    def vida(self):
        m, j = self.m, self.j
        m.hasta(1060)
        j.pon_nivel()
        self.mira(True)
        m.hasta_pc(0xDA00)
        j.empieza_vida()

    # ------------------------------------------------------------ lo que hace el BASIC tras un paso
    def corazones(self):                                               # 1560 a 1620
        for _ in range(3):
            for n in (0xD8, 0):
                self.m.hasta_pc(0xEB20)
                self.j.gesto(n)
                self.mira()

    def tras(self, v):
        """Lo que hace el BASIC con lo que devuelve un paso. Devuelve si sigue la partida."""
        m, j = self.m, self.j
        if v == PAUSA:
            m.hasta(210)
            self.mira()
            m.cuadros(30)
            m.pulsa("a")
            m.hasta(220)
            m.pulsa()
            return True
        if v & FUERA:
            self.corazones()
            for _ in range(2 * j.m[0xF03F] + 20):
                m.hasta_pc(0xEE2F)                                     # tras escribir los puntos
                j.premio()
                self.mira()
            m.hasta(1100)
            j.nivel_nuevo()
            fin = False
            if j.m[0xF03E] >= 4 and not j.m[0xF03E] - 1 & 3:
                m.hasta(1340)
                fin = self.nice_play()
            else:
                m.hasta(110)
            if fin:
                return False
            self.mira()
            self.baja()
            self.vida()
            return True
        if v & MUERTO == 0:
            m.hasta(1750)
            j.rendido()
            self.mira()
        m.hasta(1230)
        if j.hombre_menos():
            self.vida()
            return True
        m.hasta(1290)
        j.caras_del_final()
        self.mira()
        m.hasta(90)
        return False

    def nice_play(self):
        """1340 a 1550. Devuelve True si los puntos acaban la partida."""
        m, j = self.m, self.j
        self.baja()
        for n in range(73):
            if n < 72:
                m.hasta_pc(0xEB20)
            else:
                m.hasta(1480)
            j.nice_play(n)
            self.mira()
        m.hasta(1540)
        fin = j.tras_nice_play()
        m.hasta(80 if fin else 110)
        return fin

    def pon(self, a, *v):
        """Cambia la memoria en los dos sitios. Lo que salga de aqui no se ha jugado: se dice."""
        for k, x in enumerate(v):
            self.m.mem[a + k] = x
            self.j.m[a + k] = x

    def guarda(self):
        return self.m.guarda(), self.j.copia(), self.pasos

    def recupera(self, e):
        self.m.recupera(e[0])
        self.j, self.pasos = e[1].copia(), e[2]
