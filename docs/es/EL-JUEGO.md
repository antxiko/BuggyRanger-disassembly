# El juego

![la pantalla de carga](../imagenes/carga.png)

*La pantalla de carga, dibujada con los datos de la cinta (`portada1.asm`).*

Un coche con una torreta cruza una ciudad en ruinas de izquierda a derecha. Son tres fases de dos zonas, y hay que llegar al final con energía y combustible. **El coche no se para nunca, y la torreta se separa y vuela sola**: de saber usarla depende pasar.

![empezar](../imagenes/empezar.gif)

## Las teclas

| | Teclado | Joystick |
|---|---|---|
| Izquierda, derecha, abajo, arriba | 7, 8, 9 y 0 | palanca |
| Disparar | espacio | cualquier botón |
| Soltar la torreta; suelta, tirar una granada | 6 | arriba |
| Pausa | STOP | |
| Volver al menú | ESC | |

Se cambian en el menú. Al volver con ESC, **CONTINUAR sigue la partida donde estaba**.

![el menú](../imagenes/menu_redefinir.gif)

## Llevar el coche

Cada dirección hace dos cosas: **la primera pulsación apunta la torreta y, si ya apuntaba allí, obedece el coche**.

- **Derecha** acelera, hasta 8. **Izquierda** frena, y no baja de 2.
- **Arriba** salta en el sitio. **Arriba y derecha**, hacia delante, y más lejos cuanto más corre.

![acelerar y frenar](../imagenes/correr.gif)

![los saltos](../imagenes/saltos.gif)

## La torreta

![la torreta](../imagenes/torreta.gif)

- Suelta, vuela con las direcciones y dispara a los ocho lados.
- Las granadas solo se tiran con ella suelta, y antes hay que coger su caja.
- **Para acoplarla otra vez**, basta acercarla a su asiento.
- Los bidones, los barriles y los misiles **no se cogen con la torreta suelta**.

![los disparos](../imagenes/disparos.gif)

## Energía, combustible y vidas

- Tres vidas. Se pierde una al acabarse la energía o el combustible, y se vuelve al último punto de salida con todo lleno.
- El depósito lleno dura 2.016 vueltas del juego. **Yendo despacio no se llega**: a la velocidad mínima son 4.032 puntos de recorrido, y la zona más corta mide unos 6.000.
- Entre zonas y entre fases **no se rellena nada**.

![el salpicadero](../imagenes/salpicadero_estados.png)

![se acaba el combustible](../imagenes/sin_combustible.gif)

![se acaba la energía](../imagenes/muerte.gif)

![la última vida](../imagenes/partida_perdida.gif)

*A casi todas las escenas de esta web se llega escribiendo en la memoria del juego la zona, el sitio o el enemigo. No hay ninguna partida entera.*
