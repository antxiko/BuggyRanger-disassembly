# Under the hood

## Rebuilding the tape

The tape is not distributed. With your own in the root as `buggy.tsx` (51,331 bytes, sha1 `a191fa81c1228c1a4606092a67583161ff830acd`):

    make              # tracing, listings, the tape put together byte for byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the scenes
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the five listings, puts the tape together again with them and compares it whole with the original.

## The figures

| | |
|---|---|
| bytes in the five listings | 50,466 |
| of them, code | 7,590 |
| and data, named | 42,876 |
| unidentified bytes | 0 |
| instructions | 3,977 |
| commented instructions | 1,843 (46.3%) |
| routines and labels | 544 |

It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `ranuras.asm` | finds where the RAM is |
| `traslado.asm` | takes the game to its place |
| `portada1.asm` | the loading screen |
| `portada2.asm` | the dashboard |
| `juego.asm` | the game |

| In `juego.asm` | |
|---|---|
| `repaso` (0xB136) | the review |
| `toca` (0xB527) | the sound |
| `vuelta` (0xB693) | one turn of the game |
| `mira_muerte` (0xB70E) | energy or fuel runs out |
| `posa` (0xB934) | docking the turret |
| `acelera` (0xB9B2) | speeding up |
| `tira_granada` (0xBABF) | throwing a grenade |
| `dispara` (0xBAF9) | firing |
| `saca_grupo` (0xBBA8) | bringing out a group |
| `es_premio` (0xC267) | taking a prize |
| `es_moto` (0xC2F5) | the motorbike stuck to you |
| `es_serpiente` (0xC385) | the serpent |
| `le_dan` (0xC4DE) | hitting something |
| `suma_puntos` (0xC5C3) | adding points: the cap and the life that never comes |
| `ensena_lienzo` (0xCAD6) | showing the window |
| `lee_joystick` (0xCE80) | reading the joystick |

## How it is made

- **Everything is tables.** Zone, group, formation, script and class: 46 groups, 72 formations, 127 movement scripts and 81 classes (0xD20D to 0xE185). Adding a new enemy only took adding rows.
- **The scripts are four-byte steps**: how long, which figure, how far forward and how far up. A step can turn the thing into another: that is how the SPEED drops its heart.
- **There are no sprites.** The window is painted in memory, by columns, and copied whole to the screen.
- **The background is shifted dot by dot by hand.** It is painted in steps of eight and then the whole canvas is pushed. To shift it 6 or 7 dots, it is painted one further along and pushed the other way, which is shorter (0xCBF7).
- **Between 7 and 11 frames per second**, depending on what has to be moved.
- **The Spectrum shows**: both screens come in its format, and the game still gives addresses of its screen, then translated (0xCB79). That there was a Spectrum version first is our assumption.
- **House code**: the program that finds the RAM is, byte for byte and with its trailing rubbish, the one in *Simulador Profesional de Tenis*.
