#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Dizzy Balloon'
EDITOR = 'Pony'
ANIO = 1985
REPOSITORIO = 'https://github.com/antxiko/DizzyBalloon-disassembly'
SHA1 = '53816ea7540572ff5a5104280acfb3110e537361'
TAM = 6240
CODIGO = 5583
DATOS = 657
RUTINAS = 413
INSTRUCCIONES = 2948
COMENTARIOS = 1512


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Dizzy Balloon</em> es un juego de Pony de 1985, con la marca Ponyca, para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Dizzy Balloon</em> is a 1985 Pony (Ponyca) game for the MSX. All rights in the game remain with their holders. This '
       'is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Dizzy Balloon - desensamblado comentado',
        'claim': 'Un hombre encerrado en una habitaci&oacute;n que tiene que salir por el techo, a bombazos. Aqu&iacute; '
                 'est&aacute;n <b>los primeros 25 niveles jugados</b>, el c&oacute;digo m&aacute;quina comentado y el BASIC '
                 'l&iacute;nea a l&iacute;nea. Y sus secretos: <b>la hoja de los puntos miente</b>, la bola de fuego lleva '
                 'dentro un bicho que casi no se ve, y <b>la cinta &laquo;japonesa&raquo; que circula es la que Philips '
                 'vendi&oacute; en Espa&ntilde;a</b>.',
        'ficha': ['Pony, marca Ponyca - <b>1985</b>',
                  'cinta de <b>25.806 bytes</b>',
                  '<b>MSX</b>, 16 KB',
                  'Volcado <b>53816ea7...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Dizzy Balloon - commented disassembly',
        'claim': 'A man locked in a room who has to get out through the ceiling, with bombs. Here are <b>the first 25 levels '
                 'played</b>, the machine code commented and the BASIC line by line. And its secrets: <b>the score sheet '
                 'lies</b>, the fireball holds a creature you hardly ever see, and <b>the "Japanese" tape going around is the '
                 'one Philips sold in Spain</b>.',
        'ficha': ['Pony, Ponyca label - <b>1985</b>', '<b>25,806-byte</b> tape', '<b>MSX</b>, 16 KB', 'Dump <b>53816ea7...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the bombs, the ceiling, the balloon and how to get out',
   'las bombas, el techo, el globo y c&oacute;mo salir'),
  ('THE-LEVELS.html',
   'LOS-NIVELES.html',
   'The levels',
   'Los niveles',
   'the first twenty-five, played, and what changes',
   'los veinticinco primeros, jugados, y qu&eacute; cambia'),
  ('THE-CREATURES.html',
   'LOS-BICHOS.html',
   'The creatures',
   'Los bichos',
   'Bokepin, Fireball, Flatter, Gyolon and Dramin',
   'Bokepin, Fireball, Flatter, Gyolon y Dramin'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'every figure, and the sheets of the menu',
   'todas las figuras, y las hojas del men&uacute;'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eight effects, the scenes and the tunes, in MP3',
   'ocho efectos, las escenas y las m&uacute;sicas, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, and which tape this is',
   'todo lo que escribe, traducido, y qu&eacute; cinta es esta')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the lying sheet, the hidden creature and an ending nearly impossible to see',
   'la hoja que miente, el bicho escondido y un final casi imposible de ver')],
 [('THE-PROGRAMS.html',
   'LOS-PROGRAMAS.html',
   'The BASIC programs',
   'Los programas en BASIC',
   "the game's 191 lines and Philips's 101",
   'las 191 l&iacute;neas del juego y las 101 de Philips'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the tape, 16 KB and the memory',
   'rehacer la cinta, 16 KB y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
