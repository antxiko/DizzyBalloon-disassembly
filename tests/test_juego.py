"""Lo que se comprueba ejecutando la cinta, con el juego escrito otra vez al lado: si algo no coincide (memoria, casillas o puntos de la
pantalla), tools/partida.py lanza Distinta. Hace falta una BIOS japonesa de MSX1; sin ella, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes  # noqa: E402
import jugador  # noqa: E402
from escenas import encendida, causa  # noqa: E402
from juego import FUERA, MUERTO, PAUSA, RENDIDO, Juego  # noqa: E402
from partida import Partida  # noqa: E402

DISPARO = 1


def sal(p):
    """Pone al hombre arriba, con suelo debajo y el techo abierto, y salta: sale en unos pasos. La memoria se ha cambiado."""
    p.pon(0xF021, *[0] * 24)
    for f in range(2, 8):
        p.pon(0xF00A + 32 * f, *[0] * 6)
    p.pon(0xF2BA, 0x4C, 0xF0)
    p.pon(0xF2BE, 0, 0)
    p.pon(0xF08C, 0xFF, 0xFF)
    for k in range(20):
        v = p.paso(0, 1 if k > 1 else 0)
        if v is not None:
            return v
    raise AssertionError("no sale")


def pon_bicho(p, ficha, sitio, dibujo, rumbo=0):
    p.pon(ficha, sitio & 255, sitio >> 8, dibujo, rumbo)


class Cotejos(unittest.TestCase):
    def test_la_demostracion_entera(self):
        """1.017 pasos en cuatro partes: la segunda acaba saliendo por el techo."""
        p = Partida()
        p.carga()
        p.fotos = []                                                   # con fotos se comparan tambien los puntos
        self.assertEqual(p.demo(), [("guion", 128), (FUERA, 345), ("guion", 224), ("guion", 320)])
        self.assertEqual((p.pasos, p.cotejos), (1017, 1028))

    def test_la_partida_larga(self):
        """Los cuatro primeros niveles de tools/partidas.json, con NICE PLAY! y la entrada en el quinto."""
        p = encendida(1)
        p.fotos = []
        for nivel, teclas, fin in jugador.guardadas()["entera"][:4]:
            self.assertEqual(p.j.m[0xF03E], nivel)
            for q in jugador.expande(teclas):
                v = p.paso(*q)
            self.assertEqual(v, fin)
            self.assertTrue(p.tras(v))
        self.assertEqual(p.j.m[0xF03E], 5)
        self.assertGreater(p.cotejos, 1300)

    def test_del_1_al_16_y_del_17_al_25(self):
        """Las dos partidas enteras, solo con las teclas: ni un byte ni una casilla distintos."""
        r = {}
        for nombre, desde in (("entera", 1), ("desde_17", 17)):
            p = encendida(desde)
            for nivel, teclas, fin in jugador.guardadas()[nombre]:
                self.assertEqual(p.j.m[0xF03E], nivel)
                for q in jugador.expande(teclas):
                    v = p.paso(*q)
                self.assertEqual(v, fin)
                self.assertTrue(p.tras(v))
            r[nombre] = p.j.m[0xF03E], p.pasos, p.cotejos, 10 * p.j.w(0xF03A)
        print(r)
        self.assertEqual((r["entera"][0], r["desde_17"][0]), (17, 26))

    def test_cabe_en_16_kb(self):
        p = Partida(kb=16)
        p.carga()
        self.assertEqual(p.demo(200), [("guion", 128)])

    def test_la_version_en_c_es_la_misma(self):
        p = encendida(5)
        z = 1
        for q in ((0, 3),) * 6 + ((1, 0),) + ((0, 7),) * 10 + ((0, 5),) + ((0, 8),) * 3 + ((0, 0),) * 20:
            numeros = []

            def azar(_, k=[z]):
                k[0] = (k[0] * 1103515245 + 12345) & 0xFFFFFFFF
                numeros.append(k[0])
                return k[0] >> 16 & 255
            j = p.j.copia()
            j.azar_de = azar
            r, z2, v = jugador.un_paso(p.j.m, z, *q)
            self.assertEqual(j.paso(*q) or 0, v)
            self.assertTrue(jugador.igual(r, j.m[0xF000:0xF300]))
            z = z2
            if p.paso(*q) is not None:
                break

    def test_las_hojas(self):
        p = encendida(0)
        self.assertEqual(p.j.indices(), p.m.indices())
        for t, k in (("5", 1), ("6", 2)):
            p.tecla(t, 590)
            p.j.hoja(k)
            p.mira()
            p.m.hasta(600)
            p.m.pulsa("a")
            p.m.hasta(610)
            p.m.pulsa()
            p.al_menu()

    def test_los_niveles_dibujados(self):
        """Las imagenes de nivel recien empezado, contra los dos a los que se llega desde el menu."""
        for n in (1, 5):
            p = encendida(n)
            for _ in range(2):
                p.paso()
            self.assertEqual(imagenes.nivel(n).indices(), p.m.indices(), n)


class Hallazgos(unittest.TestCase):
    def mata(self, p, ficha):
        """Una casilla de explosion encima del bicho. Devuelve los puntos que da."""
        a, antes = p.j.w(ficha), p.j.w(0xF03A)
        p.pon(0xF27C, 0)
        p.pon(0xF29C, 0)
        for _ in range(2):                                             # algunos solo miran en los pasos pares
            p.pon(a, 0x10)
            p.paso()
            if not p.j.m[ficha + 2]:
                break
        self.assertEqual(p.j.m[ficha + 2], 0)
        return 10 * (p.j.w(0xF03A) - antes)

    def test_la_hoja_de_los_puntos_no_dice_lo_que_da(self):
        """La hoja dice 10, 50, 200, 200 y 500."""
        p = encendida(1)
        self.assertEqual(self.mata(p, 0xF1DA), 10)                     # Bokepin
        for nivel, ficha, dibujo, puntos in ((3, 0xF23A, 0x41, 10), (4, 0xF1BA, 0x81, 50), (2, 0xF11A, 0x90, 50), (5, 0xF17A, 0x50, 500)):
            p.pon(0xF03E, nivel)
            pon_bicho(p, ficha, 0xF14A, dibujo, 1)
            self.assertEqual(self.mata(p, ficha), puntos, hex(ficha))

    def test_dramin_vuelve(self):
        """Muerto con el huevo entero aun en el aire, por las filas 3 a 7: la rutina que le cambia la cara lo devuelve."""
        p = encendida(5)
        for _ in range(400):
            if p.paso() is not None:
                self.fail("lo han matado antes")
            if p.j.m[0xF13D] == 4:
                break
        antes = p.j.w(0xF03A)
        p.pon(p.j.w(0xF17A), 0x10)
        p.paso()
        self.assertEqual(p.j.w(0xF03A) - antes, 50)
        self.assertEqual(p.j.m[0xF17C], 0x54)

    def test_los_bichos_empujan(self):
        """De lado no matan: empujan al hombre hasta la pared, y ahi si. De arriba, matan."""
        r = {}
        for ficha, dibujo, nivel, sitio, rumbo in ((0xF1DA, 0x71, 1, 0xF2A8, 3), (0xF1BA, 0x81, 4, 0xF2A8, 3), (0xF23A, 0x41, 3, 0xF2A8, 1), (0xF1DA, 0x71, 1, 0xF22C, 5)):
            p = encendida(1)
            p.pon(0xF03E, nivel)
            for a in (0xF1BE, 0xF1DE, 0xF1FE, 0xF23E, 0xF25E):
                p.pon(a, 255, 0)
            p.pon(0xF1DC, 0)
            p.pon(0xF1FC, 0)
            pon_bicho(p, ficha, sitio, dibujo, rumbo)
            v = next(v for v in (p.paso() for _ in range(60)) if v is not None)
            r[ficha, sitio] = v, p.j.w(0xF2BA) & 31
        self.assertEqual(r, {(0xF1DA, 0xF2A8): (MUERTO, 23), (0xF1BA, 0xF2A8): (MUERTO, 23), (0xF23A, 0xF2A8): (MUERTO, 23), (0xF1DA, 0xF22C): (MUERTO, 12)})

    def test_nivel_100(self):
        """Tras el 99, la A; tras el 255, el 0."""
        for antes, cifras in ((99, b"\x0a\x00"), (255, b"\x00\x00")):
            p = encendida(1)
            p.pon(0xF03E, antes)
            self.assertEqual(sal(p), FUERA)
            p.tras(FUERA)
            self.assertEqual(p.j.m[0xF03E], antes + 1 & 255)
            self.assertEqual(bytes(p.j.m[0xF07A:0xF07C]), cifras)
            self.assertEqual(bytes(p.m.vram[0x19FE:0x1A00]), bytes(x + 0x61 for x in cifras))

    def test_el_final_por_puntos(self):
        """Con 650.240 puntos al acabar un nivel multiplo de cuatro, vuelve a la demostracion; en los demas niveles sigue, y pasada la
        cuenta de 16 bits los puntos empiezan otra vez."""
        for nivel, puntos, sigue in ((4, 0xFE00 - 1400, False), (4, 0xFE00 - 1401, True), (5, 0xFE00, True), (5, 65000, True)):
            p = encendida(1)
            p.pon(0xF03E, nivel)
            p.pon(0xF03F, 4)
            p.pon(0xF03A, puntos & 255, puntos >> 8)
            sal(p)
            self.assertEqual(p.tras(FUERA), sigue, (nivel, puntos))
            if puntos == 65000:
                self.assertEqual(p.j.w(0xF03A), 65000 + 1400 - 65536)
            if not sigue:
                p.m.hasta(1760)

    def test_el_globo_desde_el_nivel_17(self):
        t = jugador.expande(jugador.guardadas()["globo"][0][1])
        for nivel, obedece in ((1, True), (16, True), (17, False)):
            p = encendida(1)
            for q in t[:-1]:
                p.paso(*q)
            self.assertEqual(p.j.w(0xF2BE), 0xF21A)
            p.pon(0xF03E, nivel)
            p.pon(0xF1BE, 255, 0)
            p.pon(0xF21D, 1)
            p.paso(DISPARO, 7)
            # la direccion se cambia al final del paso, despues de que el globo se mueva
            self.assertEqual(p.j.m[0xF21D] == 7, obedece, nivel)

    def test_nada_suena_al_salir_un_bicho(self):
        """bit 1,(hl) donde debia ser set 1,(hl); y el Bokepin sale con la cara del final."""
        p = encendida(1)
        p.pon(0xF1DC, 0)
        p.pon(0xF1DE, 1, 0)
        p.pon(0xF1FC, 0)
        p.pon(0xF1FE, 200, 0)
        for _ in range(8):
            p.paso()
            if p.j.m[0xF1DC]:
                break
        self.assertEqual((p.j.m[0xF1DC], p.j.m[0xF0DD]), (0x81, 0))
        d = p.j.w(0xF1DA) - 0xD800
        self.assertEqual(p.m.vram[d], 0xB0)

    def test_el_espacio_del_menu_repite_el_nivel(self):
        """El disparo en el menu empieza en el ultimo nivel elegido."""
        p = encendida(5)
        while p.tras(p.paso(teclas=RENDIDO)):
            pass
        p.parte(0)
        p.corta_demo()
        p.m.hasta(480)
        p.m.pulsa("espacio")
        p.m.hasta(710)
        p.m.pulsa()
        p.m.hasta(100)
        p.j.empieza(None)
        p.mira()
        p.nivel()
        self.assertEqual(p.m.mem[0xF03E], 5)

    def test_la_explosion_y_la_pausa(self):
        p = encendida(1)
        self.assertTrue(p.tras(p.paso(teclas=PAUSA)))
        p.paso(0, 5)
        self.assertEqual(p.j.m[0xF2DF], 10)                            # la de debajo no gasta
        v = next(v for v in (p.paso() for _ in range(60)) if v is not None)
        self.assertEqual((v, causa(p)), (MUERTO, "explosion"))

    def test_la_bola_que_no_descansa(self):
        """Con 0 pasos sorteados, la cuenta da la vuelta: 254 pasos seguidos."""
        j = Juego(azar=lambda _: 0)
        j.arranca()
        j.empieza(1)
        j.nivel_nuevo()
        j.pon_nivel()
        j.m[0xF0DA] = 0
        j.m[0xF11A:0xF120] = bytes((0x6A, 0xF1, 0x90, 1, 1, 3))
        j.m[0xF01B] = 0
        j.bola()
        self.assertEqual(j.m[0xF11D], 0)
        j.bola()
        self.assertEqual(j.m[0xF11D], 255)

    def test_lo_que_no_se_ejecuta(self):
        """Ni la demostracion ni los cuatro primeros niveles leen un byte de las rutinas que no llama nadie."""
        for demo in (True, False):
            p = Partida()
            p.carga()
            for a in range(0xD7A0, 0xF000):
                p.m.leido[a] = 0
            if demo:
                p.demo()
            else:
                p.parte(0)
                p.corta_demo()
                p.empieza(1)
                for _, teclas, _ in jugador.guardadas()["entera"][:4]:
                    for q in jugador.expande(teclas):
                        v = p.paso(*q)
                    p.tras(v)
            for a, b in ((0xDCDE, 0xDD0F), (0xE250, 0xE2DD), (0xEEC7, 0xEEE0)):
                self.assertFalse(any(p.m.leido[a:b]), hex(a))
            self.assertTrue(p.m.leido[0xDD0F] and p.m.leido[0xE2DD] and p.m.leido[0xEEE0])


if __name__ == "__main__":
    unittest.main()
