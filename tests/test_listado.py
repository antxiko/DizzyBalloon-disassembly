"""Lo que se comprueba con la cinta y los listados, sin numpy ni PIL ni emulador."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import programa  # noqa: E402
import textos  # noqa: E402

BINARIOS = {"total": 0xD000, "pantallas": 0xE5B0, "dibujos": 0xD800, "dizzyballoon": 0xD7A0}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_seis_ficheros_y_nada_mas(self):
        self.assertEqual([(hex(t), n, len(d), len(r), c) for t, n, d, r, c in F.FICHEROS], [
            ("0xd3", "DB", 2662, 10, None), ("0xd0", "TOTAL", 769, 1, (0xD000, 0xD300, 0xD000)), ("0xea", "DB", 6711, 201, None),
            ("0xd0", "X", 2640, 2, (0xE5B0, 0xEFFF, 0xEE00)), ("0xd0", "X", 6144, 2, (0xD800, 0xEFFF, 0xEE00)), ("0xd0", "X", 6240, 0, (0xD7A0, 0xEFFF, 0xD7A0))])

    def test_se_vuelve_a_montar(self):
        self.assertEqual(monta_cinta.monta(F.TROZOS), F.lee_cinta())

    def test_el_primer_x_lleva_el_final_del_juego(self):
        self.assertEqual(F.PANTALLAS[0xEE10 - 0xE5B0:], F.JUEGO[0xEE10 - 0xD7A0:])

    def test_nadie_firma(self):
        """Ni un nombre de persona: solo PHILIPS, PONY INC. y PONYCA."""
        t = programa.lineas("cargador") + programa.lineas("programa")
        rem = [x for _, x in t if "REM" in x]
        self.assertEqual(rem, ["REM PHILIPS", 'REM A$="TITULO DEL PROGRAMA"'])


class Listados(unittest.TestCase):
    def test_el_nombre_en_la_cabecera(self):
        for n in list(BINARIOS) + ["cargador", "programa"]:
            self.assertIn("Dizzy Balloon", "\n".join(lee("src", n + ".asm").split("\n")[:30]), n)

    def test_datos_iguales_que_la_cinta(self):
        for n, org in BINARIOS.items():
            for l in lee("src", n + ".asm").split("\n"):
                m = re.match(r"\tdefb ([0-9a-fh,]+)\t+;\s?([0-9a-f]{4})", l)
                if m:
                    b = bytes(int(x.rstrip("h"), 16) for x in m.group(1).split(","))
                    a = int(m.group(2), 16) - org
                    self.assertEqual(b, F.TROZOS[n][a:a + len(b)], (n, l))

    def test_el_basic_da_sus_bytes(self):
        self.assertEqual(B.programa(lee("src", "cargador.bas")), F.CARGADOR)
        self.assertEqual(lee("src", "programa.bas").replace("\n", "\r\n").encode("ascii"), F.TEXTO)

    def test_cada_linea_y_cada_variable_explicadas(self):
        for k, n in (("cargador", 101), ("programa", 191)):
            ls = programa.lineas(k)
            self.assertEqual(len(ls), n)
            for num, t in ls:
                self.assertTrue(programa.explica(k, num, 0) and programa.explica(k, num, 1), (k, num))
        for _, t in programa.lineas("programa"):
            self.assertLessEqual(programa.variables(t), set(programa.VARIABLES), t)

    def test_mas_de_la_mitad_comentado(self):
        ls = [l for l in lee("src", "dizzyballoon.asm").split("\n") if re.match(r"\t.*;[0-9a-f]{4}", l) and "\tdefb" not in l]
        c = [l for l in ls if ";" in re.split(r";[0-9a-f]{4}", l, maxsplit=1)[1]]
        self.assertEqual(len(ls), 2948)
        self.assertGreater(len(c) / len(ls), 0.5)

    def test_ninguna_etiqueta_sin_nombre(self):
        for n in BINARIOS:
            self.assertNotRegex(lee("src", n + ".asm"), r"\bL_[0-9A-F]{4}\b")

    def test_las_usr_del_basic_son_entradas(self):
        usr = {int(x, 16) for x in re.findall(r"DEFUSR\d?=&H([0-9A-F]+)", F.TEXTO.decode())}
        e = {int(x, 16) for x in re.findall(r"^0x([0-9A-F]{4})   # USR", lee("src", "dizzyballoon.entries"), re.M)}
        self.assertEqual(usr, e)

    def test_lo_que_no_llama_nadie(self):
        """Ni una referencia, absoluta o relativa, en el codigo ni en el BASIC."""
        t = F.TEXTO.decode()
        for a, fin in ((0xDCDE, 0xDD0F), (0xDCE5, 0xDD0F), (0xE250, 0xE2DD), (0xEEC7, 0xEEE0)):
            self.assertNotIn(a.to_bytes(2, "little"), F.JUEGO)
            self.assertNotIn("%X" % a, t)
            for i in range(0xDA00, 0xEFFA):
                if F.B(i)[0] in (0x10, 0x18, 0x20, 0x28, 0x30, 0x38) and not a <= i < fin:
                    d = F.B(i + 1)[0]
                    self.assertNotEqual(i + 2 + (d - 256 if d > 127 else d), a, hex(i))
        self.assertFalse(re.search(r"(GOTO|GOSUB|THEN)\s*(390|400)\b", t))
        self.assertNotRegex(t, r"\bWA=1:|:WA=1")


class Juego(unittest.TestCase):
    def test_textos_traducidos(self):
        self.assertEqual([t[:2] for t in textos.tabla() if not t[0].startswith("dibujo")], textos.textos())
        self.assertTrue(all(len(t) == 4 and all(t) for t in textos.tabla()))

    def test_guion_de_la_demostracion(self):
        g = F.B(0xD800, 0x200)
        self.assertEqual([i for i, b in enumerate(g) if b == 0xFF], [0x3F, 0x15F, 0x1FF])
        self.assertLessEqual({b >> 4 for b in g if b != 0xFF}, {0, 1})
        self.assertLessEqual({b & 15 for b in g if b != 0xFF}, set(range(9)))

    def test_bit_donde_debia_ser_set(self):
        for a in (0xE0C5, 0xE189, 0xE364):
            self.assertEqual(F.B(a, 3), b"\xcb\x4e\xc9")               # bit 1,(hl) y ret
        self.assertEqual(F.B(0xE856, 3), b"\xcb\xce\xc9")              # el salto si lo hace bien: set 1,(hl) y ret

    def test_nada_de_otro_juego(self):
        malas = re.compile(r"chiemi|butamaru|hori |eggerland|locke\b|projecta|project a|fruit|jackie|farol|surtidor|konami|namcot", re.I)
        for d in ("src", "tools"):
            for n in os.listdir(os.path.join(RAIZ, d)):
                if n.endswith((".py", ".asm", ".notes", ".bas", ".tsv", ".c", ".entries", ".sh")):
                    self.assertIsNone(malas.search(lee(d, n)), n)


if __name__ == "__main__":
    unittest.main()
