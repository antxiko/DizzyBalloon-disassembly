#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas por tools/juego.py con los dibujos de la cinta. tests/test_juego.py comprueba que las pantallas son, punto
por punto, las de la cinta ejecutada.

    imagenes.py CARPETA
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import vdp  # noqa: E402
from juego import LOSETAS, Juego  # noqa: E402

FONDO = 13                                                             # el color 0 deja ver el del borde: COLOR ,,13 en la linea 20
# nombre: (tercio de la pantalla, primer dibujo de los cuatro). Los nombres en mayuscula, de la hoja SCORE
COSAS = {
    "hombre_frente": (0, 0x00), "hombre_brazos": (0, 0x04), "hombre_izquierda": (0, 0x08), "hombre_izquierda_paso": (0, 0x0C), "hombre_derecha": (0, 0x10), "hombre_derecha_paso": (0, 0x14),
    "globo": (0, 0x18), "bicho_revienta": (0, 0x1C), "bomba_0": (0, 0x20), "bomba_1": (0, 0x24), "bomba_2": (0, 0x28), "bomba_3": (0, 0x2C), "bomba_4": (0, 0x30), "bomba_5": (0, 0x34),
    "bomba_6": (0, 0x38), "bomba_7": (0, 0x3C), "bomba_8": (0, 0x40), "huevo_entero": (0, 0x44), "huevo_rajado": (0, 0x48), "huevo_roto": (0, 0x4C),
    "flatter_1": (0, 0x50), "flatter_2": (0, 0x54), "flatter_3": (0, 0x58), "seta": (0, 0x5C), "explosion": (0, 0x96),
    "bokepin_1": (0, 0xA0), "bokepin_2": (0, 0xA4), "bokepin_3": (0, 0xA8), "bokepin_choca": (0, 0xAC), "bokepin_final": (0, 0xB0),
    "gyolon_1": (0, 0xB4), "gyolon_2": (0, 0xB8), "gyolon_3": (0, 0xBC), "gyolon_choca": (0, 0xC0), "gyolon_final": (0, 0xC4),
    "dramin_1": (0, 0xC8), "dramin_2": (0, 0xCC), "dramin_3": (0, 0xD0), "dramin_huevo": (0, 0xD4), "corazon": (0, 0xD8),
    "fireball_1": (1, 0xCC), "fireball_2": (1, 0xD0), "fireball_final": (1, 0xD4),
    "planta_capullo": (2, 0xE0), "planta_flor": (2, 0xDC), "planta_marchita": (2, 0xD8)}
SUELTAS = {"planta_brote": (2, [[0xE4, 0xE5]]), "ladrillo_dos_golpes": (0, [[0x93]]), "ladrillo_un_golpe": (0, [[0x94]]), "charco": (2, [[0x9A, 0x9B], [0x9A, 0x9B]]),
           "rotulo": (0, [[0xDD + 7 * f + c for c in range(7)] for f in range(5)]), "emblema": (2, [[0xEB + 7 * f + c for c in range(7)] for f in range(3)]),
           "letrero_high": (1, [list(range(0xE8, 0xEC))]), "letrero_score": (1, [list(range(0xEC, 0xF1))]), "letrero_po_le": (1, [list(range(0xF1, 0xF6))]),
           "letrero_hit_space": (1, [list(range(0xDC, 0xE8))])}


def imagen(i, an=256, al=192):
    from PIL import Image
    im = Image.frombytes("P", (an, al), bytes(v or FONDO for v in i))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im


def losetas(t, filas):
    an, al = 8 * len(filas[0]), 8 * len(filas)
    o = bytearray()
    for fila in filas:
        for y in range(8):
            for n in fila:
                o += LOSETAS[t, n][y]
    return imagen(o, an, al)


def amplia(im, n):
    from PIL import Image
    return im.resize((im.width * n, im.height * n), Image.NEAREST)


def nivel(n):
    """El nivel n recien montado, con tres hombres."""
    j = Juego(azar=lambda v: 0)
    j.arranca()
    j.empieza(n - 1)
    j.nivel_nuevo()
    j.pon_nivel()
    j.empieza_vida()
    j.m[0xF0DA] = 0
    for _ in range(2):
        j.paso()
    return j


def main(d):
    from PIL import Image
    os.makedirs(d, exist_ok=True)

    def guarda(im, n):
        im.save(os.path.join(d, n + ".png"))
        print("%s.png %d x %d" % (n, im.width, im.height))
    for n, (t, l) in COSAS.items():
        guarda(amplia(losetas(t, [[l, l + 1], [l + 2, l + 3]]), 4), "cosa_" + n)
    for n, (t, q) in SUELTAS.items():
        guarda(amplia(losetas(t, q), 4), ("" if n.startswith(("rotulo", "emblema", "letrero")) else "cosa_") + n)
    for t in range(3):
        guarda(amplia(losetas(t, [[f * 16 + c for c in range(16)] for f in range(16)]), 3), "dibujos_tercio_%d" % (t + 1))
    j = Juego()
    j.arranca()
    j.menu()
    guarda(imagen(j.indices()), "menu")
    j.pregunta_velocidad()
    guarda(imagen(j.indices()), "menu_velocidad")
    j.hoja(1)
    guarda(imagen(j.indices()), "hoja_teclas")
    j.hoja(2)
    guarda(imagen(j.indices()), "hoja_puntos")
    for n in (1, 5, 9):
        guarda(imagen(nivel(n).indices()), "nivel_%02d_empieza" % n)
    j = nivel(4)
    j.baja(True)
    for _ in range(21):
        j.baja()
    for n in range(73):
        j.nice_play(n)
    guarda(imagen(j.indices()), "nice_play")
    # como gira el techo y que sale en cada nivel, en una tabla de 16: se ve en los GIF; aqui, los relojes de la bomba en fila
    t = Image.new("P", (9 * 18 - 2, 16))
    t.putpalette(imagen(bytes(256 * 192)).getpalette())
    t.paste(1, (0, 0, t.width, t.height))
    for k in range(9):
        l = 0x40 - 4 * k
        t.paste(losetas(0, [[l, l + 1], [l + 2, l + 3]]), (18 * k, 0))
    guarda(amplia(t, 4), "bomba_reloj")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web")
