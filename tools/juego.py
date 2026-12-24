#!/usr/bin/env python3
"""El juego escrito otra vez, rutina a rutina, desde el listado (src/dizzyballoon.asm y src/programa.bas). Con las mismas teclas y los
mismos numeros al azar hace lo mismo que la cinta: tools/partida.py pone a los dos a la vez y compara. Los dibujos salen de la cinta.

    j = Juego(azar=...); j.arranca(); j.empieza(0); j.nivel_nuevo(); j.pon_nivel(); j.empieza_vida(); j.paso(disparo, direccion)
    j.nom es la tabla de nombres (que dibujo va en cada una de las 768 casillas) y j.indices() la pantalla entera
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

BLANCO = 0x60
PAUSA, RENDIDO, MUERTO, FUERA = 1, 32, 64, 128
SONIDOS = ("reventar", "explosion", "charco", "bomba", "pie_1", "pie_2", "salto", "rebote")         # por orden: el bit 7 de F0DD primero


def _vram():
    """Los dibujos y los colores de los tres tercios, como los sube la rutina de 0xEE00 del segundo X."""
    p, c = [], []
    for t in range(3):
        a, b = bytearray(F.D(0xD800, 0x800)), bytearray(F.D(0xE300, 0x800))
        if t:
            a[0x660:0x800], b[0x660:0x800] = F.D(0xE000, 0x1A0), F.D(0xEB00, 0x1A0)
        if t == 2:
            a[0x6C0:0x800], b[0x6C0:0x800] = F.D(0xE1A0, 0x140), F.D(0xECA0, 0x140)
        p.append(bytes(a))
        c.append(bytes(b))
    return p, c


DIBUJOS, COLORES = _vram()


def _losetas():
    """{(tercio, dibujo): ocho filas de ocho indices de color}"""
    r = {}
    for t in range(3):
        for n in range(256):
            r[t, n] = [bytes(COLORES[t][8 * n + f] >> 4 if DIBUJOS[t][8 * n + f] >> (7 - b) & 1 else COLORES[t][8 * n + f] & 15 for b in range(8)) for f in range(8)]
    return r


LOSETAS = _losetas()


def pinta(nom):
    """768 numeros de dibujo a 256 x 192 indices de color."""
    o = bytearray()
    for f in range(24):
        q = [LOSETAS[f >> 3, n] for n in nom[32 * f:32 * f + 32]]
        for y in range(8):
            for z in q:
                o += z[y]
    return bytes(o)


class Juego:
    def __init__(self, memoria=None, azar=None):
        """memoria: los 64 KB (solo importan los que lee el azar de la demostracion). azar: quien da los numeros jugando."""
        self.m = bytearray(memoria if memoria else 65536)
        if not memoria:
            self.m[0xD7A0:0xF000] = F.JUEGO
        self.nom = bytearray(768)
        self.azar_de = azar
        self.basic = {"M": 2, "S0": 1, "SD": 2, "SP": 35, "PO": 5, "SE": 0}
        self.suena, self.menu_velocidad = None, 0

    def copia(self):
        j = Juego.__new__(Juego)
        j.m, j.nom, j.azar_de, j.basic = bytearray(self.m), bytearray(self.nom), self.azar_de, dict(self.basic)
        j.suena, j.menu_velocidad = self.suena, self.menu_velocidad
        return j

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    def pw(self, a, v):
        self.m[a], self.m[a + 1] = v & 255, v >> 8 & 255

    def bit(self, b):
        self.m[0xF0DD] |= 1 << b

    # ------------------------------------------------------------ 0xDAD0: el azar
    def azar(self):
        m = self.m
        if m[0xF0DA] < 3:
            m[0xF01F] = self.azar_de(m[0xF01F])
        else:
            h = self.w(0xF01D)
            if h == 0xD700:
                h = 0xD800
            self.pw(0xF01D, h - 1)
            m[0xF01F] = m[h - 1 & 0xFFFF]
        return m[0xF01F]

    # ------------------------------------------------------------ 0xDB00: los puntos
    def suma(self, n):
        self.pw(0xF03A, self.w(0xF03A) + n)
        v = self.w(0xF03A)
        for k, d in enumerate((10000, 1000, 100, 10, 1)):
            self.m[0xF05A + k], v = v // d, v % d
        self.m[0xF05F] = 0

    def cifras_de_bombas(self):                                        # 0xDB8A
        self.m[0xF07C], self.m[0xF07D] = divmod(self.m[0xF2DF], 10)

    def nivel_siguiente(self):                                         # 0xDB6F
        self.m[0xF03E] = self.m[0xF03E] + 1 & 255
        self.m[0xF07A], self.m[0xF07B] = divmod(self.m[0xF03E], 10)

    # ------------------------------------------------------------ el tablero y la pantalla
    def vacia_tablero(self):                                           # 0xDBAD
        for f in range(2, 23):
            self.m[0xF001 + 32 * f:0xF019 + 32 * f] = bytes(24)

    def pon(self, a, v):                                               # 0xDBC6
        m = self.m
        m[a] = m[a + 1] = m[a + 32] = m[a + 33] = v

    def _donde(self, a, n):                                            # 0xF09A, 0xF0BB y 0xEB40
        self.pw(0xF09A, a)
        self.pw(0xF0BB, n)
        self.pw(0xF09C, a - 0xD800)

    def _vpoke(self, d, n):
        if 0x1800 <= d < 0x1B00:
            self.nom[d - 0x1800] = n & 255

    def usr6(self):                                                    # 0xEB00
        d, n = self.w(0xF09C), self.m[0xF0BB]
        for k, q in enumerate((0, 1, 32, 33)):
            self._vpoke(d + q, n + k)

    def figura(self, a, n):                                            # 0xEBE4
        self._donde(a, n)
        self.usr6()

    def casilla(self, a, n):                                           # 0xEB40 y 0xEB33
        self._donde(a, n)
        self._vpoke(a - 0xD800, n)

    def borra_pantalla(self):                                          # 0xEB4C
        for f in range(23):
            self.nom[32 * f + 1:32 * f + 25] = bytes([BLANCO]) * 24

    # ------------------------------------------------------------ 0xDCB1: mirar cuatro casillas
    def cuatro(self, a):
        m = self.m
        m[0xF0FA:0xF0FE] = q = bytes((m[a], m[a + 1], m[a + 32], m[a + 33]))
        return q

    def quemado(self, a):                                              # 0xDCC7
        return any(v & 0xF0 == 0x10 for v in self.cuatro(a))

    def solido(self, a):                                               # 0xE425
        return any(v & 0xE0 for v in self.cuatro(a))

    @staticmethod
    def mueve(a, d):                                                   # 0xDD29
        return a + {1: -32, 2: -31, 3: 1, 4: 33, 5: 32, 6: 31, 7: -1, 8: -33}.get(d, 0)

    # ------------------------------------------------------------ 0xDBD6: las plantas
    def plantas(self):
        m = self.m
        if m[0xF01B] & 63:
            return
        for a in range(0xF2C1, 0xF2D9, 2):
            v = m[a] | m[a + 1]
            if v == 0xF0:
                m[a] = m[a + 1] = 0xA3
                self._donde(a, 0xE4)
                self._vpoke(a - 0xD800, 0xE4)
                self._vpoke(a - 0xD7FF, 0xE5)
            elif 0xA0 <= v <= 0xA3:
                self.figura(a - 32, {0xA0: 0xD8, 0xA3: 0xE0, 0xA2: 0xDC, 0xA1: 0xD8}[v])
                self.pon(a - 32, 1 if v == 0xA0 else v - 1)

    def cascotes(self):                                                # 0xDC50
        m = self.m
        if m[0xF01B] & 1:
            return
        for f in range(21, 0, -1):
            for a in range(0xF018 + 32 * f, 0xF000 + 32 * f, -1):
                if m[a] == 0xF0:
                    m[a] = 1
                    m[a + 32 if not m[a + 32] else a] = 0xF0

    def rompe_techo(self, a):                                          # 0xDC83
        m = self.m
        self.pw(0xF0BB, 0x94)
        a = 0xF020 | a & 31
        if not m[a]:
            return
        m[a] -= 1
        if m[a] == 0xF0:
            m[a] = 1
        m[a + 32] = 0xF0
        self.casilla(a + 32, 0x94)

    def revienta(self, a):                                             # 0xDD0F
        self.pon(a, 2)
        self.figura(a, 0x1C)
        self.bit(7)

    def muere_bicho(self, a, puntos):
        self.rompe_techo(a)
        self.revienta(a)
        self.m[0xF07E] = 1
        self.suma(puntos)

    # ------------------------------------------------------------ 0xDD63: la bola de fuego
    def bola(self):
        m = self.m
        if not m[0xF11C]:
            return
        m[0xF11C] = 0x90 | m[0xF01B] & 1
        if m[0xF01B] & 1:
            return
        a = self.w(0xF11A)
        if self.quemado(a):
            m[0xF11C] = 0
            return self.muere_bicho(a, 5)
        self.pon(a, 1)
        n = m[0xF11D] - 1 & 255
        if n:
            m[0xF11D] = n
            h = self.mueve(a, m[0xF11F])
            self.pw(0xF09E, h)
            q = self.cuatro(h)
            if h >> 8 != 0xF0 and h < 0xF2A0 and 0xFF not in q:
                self.pw(0xF11A, h)
            else:
                m[0xF11F] = (self.azar() & 7) + 1
        else:
            m[0xF11E] = m[0xF11E] - 1 & 255
            if not m[0xF11E]:
                m[0xF11E] = 3
                m[0xF11D] = self.azar() & 3
        self.pon(self.w(0xF11A), m[0xF11C])

    # ------------------------------------------------------------ 0xDDFF: el huevo y el charco
    def llena_charco(self, v):
        a = self.w(0xF15A)
        n = (self.m[0xF15C] - self.m[0xF15A] & 255) + 1
        for d in (a, a + 32):
            self.m[d:d + n] = bytes([v]) * n

    def charco(self):
        m, a = self.m, self.w(0xF15A)
        if not m[0xF15E]:
            m[0xF13D] = 0
            return self.llena_charco(1)
        if m[0xF15E] != 1 or not a & 1:
            if a - 1 & 31:
                self.pw(0xF15A, a - 1)
            b = self.w(0xF15C) + 1
            if b & 31 != 25:
                self.pw(0xF15C, b)
        self.llena_charco(0x14 | m[0xF01B] & 1)
        m[0xF15E] -= 1
        self.bit(5)

    def huevo(self):                                                   # 0xDE65
        m = self.m
        if m[0xF13D] < 2:
            return self.charco() if m[0xF13D] else None
        a = self.w(0xF13A)
        if self.quemado(a):
            m[0xF13D] = 1
            self.revienta(a)
        else:
            self.pon(a, 1)
            if (m[a + 64] | m[a + 65]) & 0xE0:
                a = self.escurre(a)
            else:
                m[0xF13C] = 8
                a += 32
            self.pw(0xF13A, a)
            m[0xF13E] = m[0xF13D] - 2 | 0x60
            self.pon(a, m[0xF13E])
            m[0xF13C] -= 1
            if m[0xF13C]:
                return
            m[0xF13C] = 8
            m[0xF13D] -= 1
            if m[0xF13D] != 1:
                return
        a = self.w(0xF13A)
        self.pw(0xF15A, a)
        self.pw(0xF15C, a + 1)
        m[0xF15E] = 7

    # ------------------------------------------------------------ 0xDEDF: Dramin
    def dramin(self):
        m = self.m
        if not m[0xF17C]:
            return
        a, t = self.w(0xF17A), m[0xF01B]
        if self.quemado(a):
            m[0xF17C] = 0
            self.pon(a, 2)
            return self.muere_bicho(a, 50)
        if not t & 1:
            m[0xF17C] = 0x51 if not t & 2 else 0x50 if not t & 4 else 0x52
        if not t & 7:
            if not self.azar() & 3:
                self.pon(a, 1)
                a += 1 if m[0xF17D] else -1
                if a & 31 in (1, 23):
                    m[0xF17D] = ~m[0xF17D] & 1
            self.pw(0xF17A, a)
            self.pon(a, m[0xF17C])
        elif t & 0x3E == 0x3E and a & 1 and not m[a + 64] & m[a + 65] and not m[0xF13D] and not m[0xF15E]:
            self.pw(0xF13A, a + 64)
            m[0xF13C], m[0xF13D], m[0xF13E], m[0xF17C] = 3, 4, 0x62, 0x53

    def cara_de_dramin(self):                                          # 0xE612
        if self.m[0xF13D] == 4 and self.w(0xF13A) < 0xF0FF:
            self.m[0xF17C] = 0x54

    # ------------------------------------------------------------ 0xDFAA: rebotar
    def rebota(self, a, e):
        m = self.m
        q = [bool(m[x] & 0xF0) for x in (a, a + 1, a + 33, a + 32)]
        k = 0 if e < 3 else 1 if e < 5 else 2 if e < 7 else 3
        q = q[k:] + q[:k]                                              # que la direccion quede como si fuera 1 o 2
        n = q[0] << 3 | q[1] << 2 | q[2] << 1 | q[3]
        m[0xF07F], b = n, 0
        if n:
            if e & 1:
                b = (2 if q[1] else 1) if q[0] else 3
            else:
                b = 2 if not n & 11 else 3 if not q[0] else 2 if q[2] else 1
        d = e + 2 * b
        if d >= 9:
            d -= 8
        if a < 0xF0A0:
            m[0xF07F] = d
            r = self.azar() & 3
            d = 5 if not r & 1 else 4 if r & 2 else 6
        if m[0xF07F]:
            self.bit(0)
        return d

    # ------------------------------------------------------------ 0xE075: Gyolon
    def gyolon(self):
        m = self.m
        if m[0xF03E] & 3:
            return
        if not m[0xF1BC]:
            if self.w(0xF1BE):
                return self.pw(0xF1BE, self.w(0xF1BE) - 1)
            a, d = (0xF0B7, 2) if self.azar() & 1 else (0xF0A1, 8)
            self.pw(0xF1BA, a)
            m[0xF1BD] = d
            if not self.solido(a):
                m[0xF1BC] = 0x81
                self.pw(0xF1BE, 0x180)
            return
        a, t = self.w(0xF1BA), m[0xF01B]
        if self.quemado(a):
            m[0xF1BC] = 0
            return self.muere_bicho(a, 5)
        if not t & 1:
            m[0xF1BC] = 0x81 if not t & 4 else 0x80 if not t & 8 else 0x82
        self.pon(a, 1)
        h = self.mueve(a, m[0xF1BD])
        m[0xF1BD] = self.rebota(h, m[0xF1BD])
        if m[0xF07F]:
            m[0xF1BC] = 0x83
        else:
            self.pw(0xF1BA, h)
        self.pon(self.w(0xF1BA), m[0xF1BC])

    # ------------------------------------------------------------ 0xE13C: un Bokepin
    def ficha(self, a, que):                                           # 0xE21F y 0xE228
        self.m[0xF19A:0xF1A0] = self.m[a:a + 6]
        que()
        self.m[a:a + 6] = self.m[0xF19A:0xF1A0]

    def bokepin(self):
        m = self.m
        if not m[0xF19C]:
            if self.w(0xF19E):
                return self.pw(0xF19E, self.w(0xF19E) - 1)
            a = 0xF0D6 if self.azar() & 1 else 0xF0C2
            self.pw(0xF19A, a)
            m[0xF19D] = (self.azar() & 2) + 2
            if not self.solido(a):
                m[0xF19C] = 0x81
                self.pw(0xF19E, 32)
            return
        a, t = self.w(0xF19A), m[0xF01B]
        if self.quemado(a):
            m[0xF19C] = 0
            return self.muere_bicho(a, 1)
        if t & 1:
            return
        m[0xF19C] = 0x71 if not t & 2 else 0x70 if not t & 4 else 0x72
        self.pon(a, 1)
        h = self.mueve(a, m[0xF19D])
        d = m[0xF19D] = self.rebota(h, m[0xF19D])
        if m[0xF07F]:
            m[0xF19C] = 0x73
            if d in (3, 7):
                h += 65 if d == 3 else 63
                if not m[h] | m[h + 1]:
                    self.pw(0xF19A, h - 32)
        else:
            self.pw(0xF19A, h)
        self.pon(self.w(0xF19A), m[0xF19C])

    def en_que_se_apoya(self):                                         # 0xE2DD
        self.m[0xF19F] = 0
        a = self.w(0xF19A) + 64
        for h in range(0xF1BA, 0xF27A, 32):
            if self.m[h + 2] and self.w(h) == a:
                return self.pw(0xF19E, h)

    # ------------------------------------------------------------ 0xE314: un Flatter
    def flatter(self):
        m = self.m
        if m[0xF03E] & 3 != 3:
            return
        if not m[0xF19C]:
            if self.w(0xF19E):
                return self.pw(0xF19E, self.w(0xF19E) - 1)
            a, d = (0xF0B6, 0) if self.azar() & 1 else (0xF0A2, 1)
            self.pw(0xF19A, a)
            m[0xF19D] = d
            if not self.solido(a):
                m[0xF19C] = 0x41
                self.pw(0xF19E, 0x300)
            return
        a, t = self.w(0xF19A), m[0xF01B]
        if self.quemado(a):
            m[0xF19C] = 0
            return self.muere_bicho(a, 1)
        m[0xF19C] = 0x40 | t & 3
        if not t & 8 and not t & 1:
            return
        self.pon(a, 1)
        if a & 31 in (1, 23):
            m[0xF19D] ^= 255
            a += 32
        a += 1 if m[0xF19D] & 1 else -1
        if a >= 0xF2C0:
            a -= 32
        self.pw(0xF19A, a)
        self.pon(a, m[0xF19C])

    # ------------------------------------------------------------ 0xE3FE: la bomba y la explosion
    def apoya(self, f):
        self.pon(self.w(f), 1)
        self.ficha(f, self.en_que_se_apoya)

    def bomba(self):                                                   # 0xE508
        m = self.m
        if not m[0xF27C]:
            return
        self.bit(4)
        sube = False
        if m[0xF29E]:
            m[0xF29F] = m[0xF29F] - 1 & 255
            a = self.w(0xF27A)
            if m[0xF29F] and a >= 0xF080:
                sube, v = True, m[a - 32] | m[a - 31]
                self.pw(0xF27A, a - 64)
                if v & 0xF0:
                    return self._estalla(a - 64)
            else:
                m[0xF29E] = 0
        if not sube:
            if self.quemado(self.w(0xF27A)) or any(v & 0xF0 == 0x90 for v in m[0xF0FA:0xF0FE]):
                m[0xF27D] = 0
        m[0xF27C] = m[0xF27D] | 0x30
        if not m[0xF01B] & 3:
            if not m[0xF27D]:
                return self._estalla(0xF27D)
            m[0xF27D] -= 1
        self._sitio_de_la_bomba()
        a = self.w(0xF27A)
        if all(v & 0xE0 for v in self.cuatro(a)):
            m[0xF27D] = 0
        if m[0xF29B]:
            self.pon(a, m[0xF27C])

    def _estalla(self, h):                                             # 0xE57D
        m = self.m
        m[0xF29C] = 4
        m[0xF27C] = m[0xF07E] = m[0xF29B] = 0
        self.pon(h, 0)                                                 # con HL en 0xF27D pone a cero variables, no casillas

    def _sitio_de_la_bomba(self):                                      # 0xE590
        m, h = self.m, self.w(0xF27E)
        if not h >> 8:
            h = self.w(0xF27A)
            if not (m[h + 64] | m[h + 65]) & 0xE0:
                h += 32
        else:
            h = self.w(h) - 64
            if self.solido(h):
                self.bit(0)
        for d in (0, 1, -1):
            if not self.solido(h + d):
                return self.pw(0xF27A, h + d)

    def explosion(self):                                               # 0xE43A
        m = self.m
        q = m[0xF29C]
        if not q:
            return
        self.bit(6)
        lado = 10 - 2 * max(q, 2)
        a, b = self.w(0xF29A), self.w(0xF27A)
        if not a >> 8:
            a = b
            self.pw(0xF29A, a)
        for f in range(lado):
            for c in range(lado):
                h = a + 32 * f + c
                if not 0xF040 <= h < 0xF2E0 or not 0 < h & 31 < 25:
                    continue
                m[h] = 1 if q == 1 else 0x10 | (2 if h & 31 > b & 31 else 0) | (h >= (b | 31))
        if q != 2:
            self.pw(0xF29A, a - 33)
        m[0xF29C] -= 1
        if m[0xF29C]:
            return
        if m[0xF07E]:
            if m[0xF27F]:
                self.suma(20)
        else:
            self.pon(b, 0xFF)
            self.figura(b, 0x5C)

    # ------------------------------------------------------------ 0xE628: el hombre
    def apoya_hombre(self):
        if self.m[0xF2BC]:
            if self.quemado(self.w(0xF2BA)):
                self.m[0xF01A] |= MUERTO
            else:
                self.apoya(0xF2BA)

    def salto(self):                                                   # 0xE65D: hacia donde, o None
        m = self.m
        if not m[0xF2DA]:
            return None
        m[0xF2DA] -= 1
        n, d = m[0xF2DA] << (not m[0xF2DC]), m[0xF2DB]
        return 1 if n >= 6 else d if n >= 4 else {1: 0, 2: 3}.get(d, 7) if n >= 2 else {1: 5, 2: 4}.get(d, 6)

    def cae(self):                                                     # 0xE6A8
        m, a = self.m, self.w(0xF2BA) + 64
        if (m[a] | m[a + 1]) & 0xF0 < 0x20:
            return 5
        if m[0xF2BC] & 15 in (3, 5):
            m[0xF2BC] = (m[0xF2BC] & 15) - 1 | 0x20
            self.bit(2)
            return 0
        return None

    def mueve_hombre(self, d):                                         # 0xE6DC
        h = self.mueve(self.w(0xF2BA), d)
        self.pw(0xF09E, h)
        if any(v & 0xF0 == 0xF0 for v in self.cuatro(h)):
            self.m[0xF2BC], self.m[0xF2DA] = 0x21, 0
        else:
            self.pw(0xF2BA, h)

    def abajo(self):                                                   # 0xE709
        m, a = self.m, self.w(0xF2BA)
        d, e = m[a + 64], m[a + 65]
        if not d & e & 0xE0:
            return
        if a & 1 and a < 0xF280 and d == e == 0xA1:
            if m[0xF21C]:                                              # 0xED65
                self.bit(1)
                self.figura(self.w(0xF21A), 0x5C)
                self.pon(self.w(0xF21A), 0xFF)
            m[0xF21C], m[0xF21D] = 0xB0, 5
            return self.pw(0xF21A, a + 64)
        self.pone_bomba()

    def pone_bomba(self):                                              # 0xE731
        m, a = self.m, self.w(0xF2BA)
        if m[0xF27C] | m[0xF29C] or self.solido(a - 64):
            return
        if not m[0xF0DB]:
            self.pw(0xF27A, a)
            m[0xF27C], m[0xF27D], m[0xF29E] = 0x38, 8, 0
            return self.pw(0xF2BA, a - 64)
        if m[0xF2BF] or not m[a + 64] & m[a + 65] & 0xE0 or not m[0xF2DF]:
            return
        m[0xF2DF] -= 1
        self.pw(0xF27A, a - 64)
        m[0xF27C] = 0x38
        m[0xF27D] = (self.azar() & 3) + 3
        m[0xF29E], m[0xF29F] = 1, 10
        m[0xF2BC] |= 1

    def anda(self, d):                                                 # 0xE7DA
        m = self.m
        if m[0xF2BC] == (0x22 if d == 3 else 0x24):
            m[0xF2BC], d = 0x20, 0
        else:
            m[0xF2BC] = 0x25 if d == 3 else 0x23
        h = self.mueve(self.w(0xF2BA), d)
        if not self.solido(h):
            self.pw(0xF2BA, h)
        self.bit(3)

    def empieza_salto(self, d):                                        # 0xE813
        m = self.m
        if self.solido(self.w(0xF2BA) - 32):
            return
        v = m[0xF2BC]
        if v != 0x20 and d == (2 if v == 0x22 else 8):
            return
        m[0xF2DB] = d
        m[0xF2DC], m[0xF2DA] = (1, 10) if m[0xF2BD] else (0, 5)
        self.bit(1)

    def aparta(self):                                                  # 0xE859
        m = self.m
        q = [v & 0xE0 for v in self.cuatro(self.w(0xF2BA))]
        d = (5 if q[1] else 3) if q[0] else 7 if q[1] else (1 if q[3] else 3) if q[2] else 7 if q[3] else 0
        if d:
            m[0xF2BC], m[0xF2DA] = 0x21, 0
        h = self.mueve(self.w(0xF2BA), d)
        if not self.solido(h):
            self.pw(0xF2BA, h)

    def escurre(self, a):                                              # 0xE8BE
        b, c, d, e = (v & 0xE0 for v in self.m[a + 63:a + 67])
        if c:
            return a if d or e else a + 1
        return a if not d or b else a - 1

    def hombre(self):                                                  # 0xE8E5
        m = self.m
        if not m[0xF2BC]:
            return
        if m[0xF2BF]:
            h = self.w(self.w(0xF2BE)) - 64
            if not self.solido(h):
                self.pw(0xF2BA, h)
        self.aparta()
        if self.quemado(self.w(0xF2BA)) or any(v & 0xF0 in (0x50, 0x70, 0x80, 0x90) for v in m[0xF0FA:0xF0FE]):
            m[0xF01A] |= MUERTO
            return
        d = self.salto()
        if d is None:
            d = self.cae()
        if d is not None:
            self.mueve_hombre(d)
        else:
            if m[0xF2BC] == 0x21:
                m[0xF2BC] = 0x20
            d = m[0xF0DC]
            if m[0xF0DB]:
                self.pone_bomba()
            elif d == 5:
                self.abajo()
            elif d in (3, 7):
                self.anda(d)
            elif d in (1, 2, 8):
                self.empieza_salto(d)
            self.pw(0xF2BA, self.escurre(self.w(0xF2BA)))
        self.aparta()
        a = self.w(0xF2BA)
        if self.solido(a):
            m[0xF01A] |= MUERTO
            return
        self.pon(a, m[0xF2BC])
        if a < 0xF040:
            m[0xF01A] |= FUERA

    # ------------------------------------------------------------ 0xE9BF: lo demas
    def techo_gira(self):
        m = self.m
        if m[0xF01A] or m[0xF01B] & 63 or m[0xF03E] >= 25 or m[0xF03E] >= 9 and m[0xF01B]:
            return
        q = [v or 1 for v in m[0xF021:0xF039]]
        m[0xF021:0xF039] = bytes(q[1:] + q[:1])

    def sale_bola(self):                                               # 0xE9F8
        m = self.m
        if m[0xF03E] & 3 != 2 or not m[0xF01C] & 1 or not m[0xF01B] & 128 or m[0xF11C]:
            return
        if m[0xF0FF]:
            m[0xF0FF] -= 1
            return
        a = 0xF177 if self.azar() & 1 else 0xF161
        if not self.solido(a):
            self.pw(0xF11A, a)
            m[0xF11C] = 0x90
            m[0xF11D] = m[0xF11E] = m[0xF11F] = 3
            m[0xF0FF] = 16

    def adelanta_bokepin(self):                                        # 0xEA46
        m = self.m
        if not m[0xF1DC] | m[0xF1FC] and m[0xF1DE] >= 0x12:
            m[0xF1DE] = 0x10

    def lleva_globo(self):                                             # 0xEA5B
        m, h = self.m, self.w(0xF2BE)
        if m[0xF03E] < 17 and h >> 8 and m[0xF0DB] and m[0xF0DC] and m[h + 2] & 0xF0 == 0xB0:
            m[h + 3] = m[0xF0DC]

    def globo(self):                                                   # 0xEA7C
        m = self.m
        if not m[0xF19C]:
            return
        a = self.w(0xF19A)
        if self.quemado(a) or any(v & 0xF0 == 0x90 for v in m[0xF0FA:0xF0FE]):
            m[0xF19C] = 0
            return self.revienta(a)
        if m[0xF01B] & 1:
            return
        self.pon(a, 1)
        h = self.mueve(a, m[0xF19D])
        m[0xF19D] = self.rebota(h, m[0xF19D])
        if not m[0xF07F]:
            self.pw(0xF19A, h)
        self.pon(self.w(0xF19A), m[0xF19C])

    def sonido(self):                                                  # 0xEF26
        self.suena = None
        for k, n in enumerate(SONIDOS):
            if self.m[0xF0DD] >> (7 - k) & 1:
                self.suena = n
                if n == "rebote":
                    self.azar()                                        # la nota
                return

    # ------------------------------------------------------------ pintar
    def borra_vaciadas(self):                                          # 0xEB65
        m = self.m
        self.pw(0xF0BB, BLANCO)
        for f in range(22, 0, -1):
            for a in range(0xF018 + 32 * f, 0xF000 + 32 * f, -1):
                if 0 < m[a] < 3:
                    m[a] -= 1
                    if not m[a]:
                        self.casilla(a, BLANCO)

    def pinta_techo(self):                                             # 0xEB98
        m = self.m
        for f in range(22, 0, -1):
            for a in range(0xF018 + 32 * f, 0xF000 + 32 * f, -1):
                v = m[a]
                if v == 0xF2:
                    self.casilla(a, 0x93)
                elif v in (0xF0, 0xF1):
                    self.casilla(a, 0x94)
                elif v & 0xF0 == 0x10:
                    self.casilla(a, v + 0x86)

    def pinta_hombre(self):                                            # 0xED1A
        v = self.m[0xF2BC]
        if v:
            self.figura(self.w(0xF2BA), 4 * (v - 0x20) if 0x20 <= v < 0x25 else 0x14)

    def pinta_bichos(self):                                            # 0xDA6E
        m, w, fig = self.m, self.w, self.figura
        if m[0xF11C]:
            fig(w(0xF11A), {0x90: 0xCC, 0x91: 0xD0}.get(m[0xF11C], 0xD4))
        if m[0xF13D] >= 2:
            fig(w(0xF13A), {0x62: 0x44, 0x61: 0x48}.get(m[0xF13E], 0x4C))
        if m[0xF17C]:
            fig(w(0xF17A), {0x50: 0xC8, 0x51: 0xCC, 0x52: 0xD0}.get(m[0xF17C], 0xD4))
        if m[0xF21C]:
            fig(w(0xF21A), 0x18)
        if m[0xF1BC]:
            fig(w(0xF1BA), {0x80: 0xB4, 0x81: 0xB8, 0x82: 0xBC, 0x83: 0xC0}.get(m[0xF1BC], 0xC4))
        for f in (0xF1DA, 0xF1FA):
            if m[f + 2]:
                fig(w(f), {0x70: 0xA0, 0x71: 0xA4, 0x72: 0xA8, 0x73: 0xAC}.get(m[f + 2], 0xB0))
        for f in (0xF23A, 0xF25A):
            if m[f + 2]:
                fig(w(f), {0x40: 0x50, 0x42: 0x58}.get(m[f + 2], 0x54))
        if m[0xF27C]:
            fig(w(0xF27A), 0x20 + 4 * min(m[0xF27C] & 15, 8))
        self.pinta_techo()
        self.cifras_de_bombas()
        self.pinta_bombas()

    def _cifras(self, d, a, n):                                        # 0xEE26
        for k in range(n):
            self._vpoke(d + k, self.m[a + k] + 0x61)

    def pinta_bombas(self):                                            # 0xEE15
        self._cifras(0x19FB, 0xF07C, 2)

    def pinta_puntos(self):                                            # 0xEE0A
        self._cifras(0x199A, 0xF05A, 6)

    def pinta_nivel(self):                                             # 0xEE1D
        self._cifras(0x19FE, 0xF07A, 2)

    def pinta_record(self):                                            # 0xEDF4
        if self.w(0xF03A) > self.w(0xF03C):
            self.pw(0xF03C, self.w(0xF03A))
            self._cifras(0x193A, 0xF05A, 6)

    # ------------------------------------------------------------ 0xDA00: un paso
    def paso(self, disparo=0, direccion=0, teclas=0, corte=None):
        """Devuelve lo que se le cuenta al BASIC, o None si se sigue; "guion" si se ha acabado la parte. teclas: PAUSA o RENDIDO.
        corte: el mando con que alguien ha pulsado en la demostracion."""
        m = self.m
        m[0xF0DD] = m[0xF01A] = 0
        self.pw(0xF01B, self.w(0xF01B) - 1)
        m[0xF2BD], m[0xF0DC] = m[0xF0DC], 0
        demo = m[0xF0DA] >= 3
        if not demo:
            m[0xF0DC], m[0xF0DB] = direccion, 255 if disparo else 0
        elif not m[0xF01B] & 1:                                        # 0xEFD8
            g = self.w(0xF2FA)
            self.pw(0xF2FA, g + 1)
            if m[g] & 15 >= 9:
                return "guion"
            m[0xF0DB], m[0xF0DC] = m[g] & 0xF0, m[g] & 15
        m[0xF01A] = teclas
        self.cascotes()
        if m[0xF27C]:
            self.apoya(0xF27A)
        self.huevo()
        self.apoya_hombre()
        if not m[0xF01A] & MUERTO:
            self.plantas()
            self.bola()
            self.dramin()
            self.cara_de_dramin()
            self.ficha(0xF21A, self.globo)
            self.gyolon()
            self.ficha(0xF1DA, self.bokepin)
            self.ficha(0xF1FA, self.bokepin)
            self.ficha(0xF23A, self.flatter)
            self.ficha(0xF25A, self.flatter)
            self.bomba()
            self.explosion()
            self.hombre()
            self.techo_gira()
            self.sale_bola()
            self.adelanta_bokepin()
            self.lleva_globo()
            self.sonido()
        self.borra_vaciadas()
        self.pinta_hombre()
        self.pinta_todo()
        r = m[0xF01A]
        if r:
            return r
        if demo:
            self.nom[0x1E7:0x1F3] = bytes(range(0xDC, 0xE8))           # 0xEE6E: HIT SPACE KEY
            if corte is not None:
                m[0xF0DA] = corte
                return 0
        return None

    def pinta_todo(self):
        """De 0xDA6E a 0xDAA8."""
        self.pinta_bichos()
        if self.m[0xF0DA] < 3:
            self.pinta_puntos()
        if self.m[0xF01A] & 0x7F:
            self.plantas()

    # ------------------------------------------------------------ lo fijo de la pantalla y las hojas (0xEE80)
    def fondo(self):
        """Lo que monta la rutina de 0xEE00 del segundo X."""
        self.nom[:] = b"\x95" * 768
        for f in range(5):
            self.nom[0x39 + 32 * f:0x40 + 32 * f] = bytes(range(0xDD + 7 * f, 0xE4 + 7 * f))
        self.nom[0x11A:0x11E], self.nom[0x17A:0x17F], self.nom[0x1DA:0x1DF] = bytes(range(0xE8, 0xEC)), bytes(range(0xEC, 0xF1)), bytes(range(0xF1, 0xF6))
        for f in range(3):
            self.nom[0x299 + 32 * f:0x2A0 + 32 * f] = bytes(range(0xEB + 7 * f, 0xF2 + 7 * f))

    def hoja(self, k):
        """0 el menu, 1 las teclas, 2 los puntos."""
        a = (0x3800, 0x3A80, 0x3D00)[k]
        for f in range(20):
            q = bytearray(F.T(a + 32 * f, 25))
            if not k and f == 9:
                q[11] = self.menu_velocidad
            self.nom[64 + 32 * f:89 + 32 * f] = q
        self.pw(0xF2FC, a + 640)
        self.pw(0xF2FE, 0x1AC0)

    # ------------------------------------------------------------ lo que hace el programa en BASIC, por sus lineas
    def pokes(self, a, *v):
        self.m[a:a + len(v)] = bytes(v)

    def arranca(self):                                                 # 20 a 80
        m = self.m
        self.fondo()
        m[0xF000:0xF300] = b"\xff" * 768
        self.vacia_tablero()
        for a in (0xF03A, 0xF05A, 0xF07A, 0xF2DA):                     # 290
            m[a:a + 6] = bytes(6)
        self.marcador_a_cero()

    def marcador_a_cero(self):                                         # 270
        self.basic["S0"] = 0
        self.pokes(0xF01D, 1, 0)
        self.pinta_record()
        self.pinta_puntos()
        self.pinta_nivel()

    def a_su_sitio(self):                                              # 870
        m = self.m
        m[0xF01A] = m[0xF01B] = m[0xF01D] = 0
        m[0xF01F] = 1
        for a in (0xF11C, 0xF13D, 0xF15E, 0xF21C, 0xF23C, 0xF25C, 0xF2BC, 0xF27C):
            m[a] = 0
        m[0xF29B] = 0xF2
        self.pokes(0xF1DA, 0xD6, 0xF0, 0x70, 1, 255, 0)
        self.pokes(0xF1FA, 0xC2, 0xF0, 0x70, 1, 255, 0)

    def parte(self, k):
        """Las cuatro partes de la demostracion: lineas 1760 a 1920."""
        m, b = self.m, self.basic
        if k == 0:
            m[0xF2DF] = 50
            self.pokes(0xF2FA, 0, 0xD8)
        self.a_su_sitio()                                              # 300
        for a in (0xF0DA, 0xF13A, 0xF15A, 0xF27A, 0xF29A):
            m[a:a + 6] = bytes(6)
        m[0xF29B] = 0xF2
        self.pokes(0xF17A, 0x6C, 0xF0, 0, 0)
        m[0xF1BC], m[0xF1BE], m[0xF1BF] = 0, 255, 0
        self.vacia_tablero()
        m[0xF021:0xF039] = b"\xf1" * 24
        self.borra_pantalla()
        self.pokes(0xF01B, 0, 0, 0, 0xD8)                              # 780
        m[0xF0DE], m[0xF0DF], m[0xF03E], m[0xF0DA] = b["SP"], b["SD"], 1, 255
        self.pokes(0xF2BA, 0xAB if k == 2 else 0xAC, 0xF2, 0x20)
        if k < 2:
            self.pokes(0xF1DA, *((0xB5, 0xF1) if k == 0 else (0xAC, 0xF0)))
            m[0xF1DD] = 7 if k == 0 else 5
        if k == 2:
            self.pokes(0xF2FA, 0xF0, 0xD8)
        if k == 3:
            m[0xF1DD], m[0xF1FD] = 6, 4
            self.pokes(0xF17A, 0x6A, 0xF0, 0x50)

    def menu(self):                                                    # 420 a 460
        self.borra_pantalla()
        self.m[0xF0DF] = self.basic["SD"]
        self.menu_velocidad = self.basic["SD"] + 0x61
        self.hoja(0)

    def pregunta_velocidad(self):                                      # 620
        self.nom[0x26B:0x276] = F.B(0xD7A0, 11)

    def velocidad(self, n):                                            # 660 a 700, y la 460
        b = self.basic
        b["SD"], b["SP"] = n, {1: 25, 2: 35, 3: 50}[n]
        self.m[0xF0DE], self.m[0xF0DF] = b["SP"], n
        self.menu_velocidad = n + 0x61
        self.hoja(0)

    def empieza(self, s0=None):                                        # 710 a 760
        m, b = self.m, self.basic
        if s0 is not None:
            b["S0"] = s0
        m[0xF03E] = b["S0"]
        self.pw(0xF03A, 0)
        self.suma(0)
        m[0xF03F], m[0xF2DF] = b["M"], b["PO"]
        self.cifras_de_bombas()
        self.pinta_bombas()

    def nivel_nuevo(self):                                             # 1090 a 1180
        m, b = self.m, self.basic
        self.nivel_siguiente()
        self.pinta_nivel()
        m[0xF2DF] = min(99, m[0xF2DF] + b["PO"])
        self.cifras_de_bombas()
        m[0xF021:0xF039] = bytes([0xF2 if m[0xF03E] - 1 & 8 else 0xF1]) * 24
        m[0xF03F] = min(4, m[0xF03F] + 1)
        b["SE"] = 1

    def baja(self, primera=False):                                     # 0xEE30 y 0xEE3F
        if primera:
            self.m[0xF27A] = self.m[0xF29C] = 0
            if self.m[0xF17C]:
                self.figura(self.w(0xF17A), 0xC8)
        for f in range(21, -1, -1):
            self.nom[32 * f + 33:32 * f + 57] = self.nom[32 * f + 1:32 * f + 25]

    def pon_nivel(self):                                               # 950 a 1070
        m = self.m
        self.borra_pantalla()
        self.a_su_sitio()
        self.vacia_tablero()
        if self.basic["SE"]:
            if m[0xF03E] - 1 & 4:
                self.pokes(0xF17A, 0x6C, 0xF0, 0x50, 0)
            else:
                m[0xF17C] = 0
        m[0xF1BC], m[0xF1BE], m[0xF1BF] = 0, 255, 0
        self.pokes(0xF23E, 160, 0)
        self.pokes(0xF25E, 240, 0)
        m[0xF0FF], m[0xF11C] = 80, 0
        self.reserva()
        self.basic["SE"] = 0

    def reserva(self):                                                 # 0xEDAD
        m = self.m
        for d in (0x23A, 0x25A):
            self.nom[d:d + 6] = bytes([BLANCO]) * 6
        if m[0xF03F]:
            m[0xF2BC] = 0x20
            for k in range(min(m[0xF03F], 4) - 1):
                self.pw(0xF2BA, 0xF23A + 2 * k)
                self.pinta_hombre()

    def empieza_vida(self):                                            # 130 a 160
        m = self.m
        self.pokes(0xF2BA, 0xAC, 0xF2, 0x20)
        m[0xF2DA] = m[0xF27C] = m[0xF29C] = m[0xF21F] = 0

    def gesto(self, n):
        """1560 a 1620: el hombre (0) y el corazon (0xD8), por turnos."""
        self.m[0xF09C], self.m[0xF0BB] = self.m[0xF2BA], n
        self.usr6()

    def rendido(self):                                                 # 1720
        self.m[0xF0BB] = 4
        self.pw(0xF09C, self.w(0xF2BA) - 0xD800)
        self.usr6()

    def hombre_menos(self):                                            # 1190 a 1230; devuelve los que quedan
        self.m[0xF03F] -= 1
        return self.m[0xF03F]

    def caras_del_final(self):                                         # 0xED7C, y el record
        m = self.m
        for a, v in ((0xF11C, 0x93), (0xF17C, 0x53), (0xF1BC, 0x84), (0xF1DC, 0x74), (0xF1FC, 0x74)):
            if m[a]:
                m[a] = v
        self.pinta_todo()
        self.pinta_record()

    def premio(self):                                                  # 1650: 500 puntos
        self.suma(50)
        self.pinta_puntos()

    def nice_play(self, n):
        """1350 a 1470, la figura n (0 a 71); con 72, el hombre y el letrero."""
        if n < 72:
            i, k = divmod(n % 36, 3)
            d = (0x1800 + 0x40 * (k + 1) if n < 36 else 0x1A20 + 0x40 * k) + 2 * i + 1
            self.m[0xF0BB] = 0xD8 if n < 36 else 0xDC
        else:
            d, self.m[0xF0BB] = 0x19CC, 0
        self.pw(0xF09C, d)
        self.usr6()
        if n >= 72:
            self.nom[0x148:0x152] = F.B(0xD7B0, 10)

    def tras_nice_play(self):                                          # 1520 a 1550; True si se acaba la partida
        m = self.m
        m[0xF03F] = max(3, m[0xF03F])
        if m[0xF03B] > 0xFD:
            return True
        m[0xF17C] = 0
        return False

    def indices(self):
        return pinta(self.nom)
