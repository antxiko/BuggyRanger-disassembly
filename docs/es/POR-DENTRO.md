# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `buggy.tsx` (51.331 bytes, sha1 `a191fa81c1228c1a4606092a67583161ff830acd`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las escenas
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los cinco listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los cinco listados | 50.466 |
| de ellos, código | 7.590 |
| y datos, con nombre | 42.876 |
| bytes sin identificar | 0 |
| instrucciones | 3.977 |
| instrucciones comentadas | 1.843 (46,3 %) |
| rutinas y etiquetas | 544 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `ranuras.asm` | busca dónde está la RAM |
| `traslado.asm` | lleva el juego a su sitio |
| `portada1.asm` | la pantalla de carga |
| `portada2.asm` | el salpicadero |
| `juego.asm` | el juego |

| En `juego.asm` | |
|---|---|
| `repaso` (0xB136) | el repaso |
| `toca` (0xB527) | el sonido |
| `vuelta` (0xB693) | una vuelta de la partida |
| `mira_muerte` (0xB70E) | se acaba la energía o el combustible |
| `posa` (0xB934) | acoplar la torreta |
| `acelera` (0xB9B2) | acelerar |
| `tira_granada` (0xBABF) | tirar una granada |
| `dispara` (0xBAF9) | disparar |
| `saca_grupo` (0xBBA8) | sacar un grupo |
| `es_premio` (0xC267) | coger un premio |
| `es_moto` (0xC2F5) | la moto pegada |
| `es_serpiente` (0xC385) | la serpiente |
| `le_dan` (0xC4DE) | dar a algo |
| `suma_puntos` (0xC5C3) | sumar puntos: el tope y la vida que no llega |
| `ensena_lienzo` (0xCAD6) | enseñar la ventana |
| `lee_joystick` (0xCE80) | leer el joystick |

## Cómo está hecho

- **Todo son tablas.** Zona, grupo, formación, guion y clase: 46 grupos, 72 formaciones, 127 guiones de movimiento y 81 clases (0xD20D a 0xE185). Para poner un enemigo nuevo bastaba con añadir filas.
- **Los guiones son pasos de cuatro bytes**: cuánto dura, qué figura, cuánto avanza y cuánto sube. Un paso puede convertir la cosa en otra: así suelta el SPEED su corazón.
- **No hay sprites.** La ventana se pinta en memoria, por columnas, y se copia entera a la pantalla.
- **El fondo se corre punto a punto a mano.** Se pinta de ocho en ocho y luego se empuja el lienzo entero. Para correrlo 6 o 7 puntos, se pinta uno más allá y se empuja al revés, que es más corto (0xCBF7).
- **Entre 7 y 11 cuadros por segundo**, según lo que haya que mover.
- **Se nota el Spectrum**: las dos pantallas vienen en su formato, y el juego sigue dando direcciones de su pantalla, que luego traduce (0xCB79). Que hubiera antes una versión de Spectrum es suposición nuestra.
- **Código de la casa**: el programa que busca la RAM es, byte a byte y con su basura final, el de *Simulador Profesional de Tenis*.
