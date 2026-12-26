#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Buggy Ranger'
EDITOR = 'Dinamic'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/BuggyRanger-disassembly'
SHA1 = 'a191fa81c1228c1a4606092a67583161ff830acd'
TAM = 50466
CODIGO = 7590
DATOS = 42876
RUTINAS = 544
INSTRUCCIONES = 3977
COMENTARIOS = 1843


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Buggy Ranger</em> es un juego de Dinamic de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Buggy Ranger</em> is a 1990 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Buggy Ranger - desensamblado comentado',
        'claim': 'Un coche que no se para y una torreta que vuela sola. Aqu&iacute; est&aacute;n <b>las seis zonas enteras</b> '
                 'con todo lo que sale, los enemigos, los tres jefes y <b>c&oacute;mo se pasan el muro y la v&iacute;a '
                 'elevada</b>, que el juego no lo dice. Y sus fallos: <b>una vida extra que no llega nunca</b> y una torreta que '
                 'se suelta sin tocar nada.',
        'ficha': ['Dinamic - <b>1990</b>',
                  'de <b>Iron Byte</b>',
                  '<b>una cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>3 fases</b>, 6 zonas',
                  'Volcado <b>a191fa81...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. A casi todas las escenas se llega escribiendo en la memoria del '
                 'juego.'},
 'en': {'titulo': 'Buggy Ranger - commented disassembly',
        'claim': 'A buggy that never stops and a turret that flies on its own. Here are <b>the six zones in full</b> with '
                 'everything on them, the enemies, the three bosses and <b>how to get past the wall and the elevated track</b>, '
                 'which the game never says. And its bugs: <b>an extra life that never comes</b> and a turret that lets itself '
                 'go.',
        'ficha': ['Dinamic - <b>1990</b>',
                  'by <b>Iron Byte</b>',
                  '<b>one tape</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>3 phases</b>, 6 zones',
                  'Dump <b>a191fa81...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Almost every scene is reached by writing into the '
                 "game's memory."}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the buggy and the turret',
   'las teclas, el coche y la torreta'),
  ('THE-PHASES.html',
   'LAS-FASES.html',
   'The phases',
   'Las fases',
   'the six zones in full, the wall and the elevated track',
   'las seis zonas enteras, el muro y la v&iacute;a elevada'),
  ('ENEMIES-AND-PRIZES.html',
   'ENEMIGOS-Y-PREMIOS.html',
   'Enemies and prizes',
   'Enemigos y premios',
   'what each one takes, what it is worth and how to hit it',
   'cu&aacute;nto aguanta cada uno, cu&aacute;nto vale y c&oacute;mo se le da'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'every figure, the signs, the city and the letters',
   'todas las figuras, los r&oacute;tulos, la ciudad y las letras'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eleven effects in MP3, and no music',
   'once efectos en MP3, y ninguna m&uacute;sica'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, and what it never gets to write',
   'todo lo que escribe, y lo que no llega a escribir')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden heart, the life that never comes and the crossed sheets',
   'el coraz&oacute;n escondido, la vida que no llega y las hojas cruzadas')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, a game made of tables and a background pushed by hand',
   'la cinta, un juego hecho de tablas y un fondo empujado a mano')]]

VIEJAS = {}

LOGOTIPO = 'carga.png'
