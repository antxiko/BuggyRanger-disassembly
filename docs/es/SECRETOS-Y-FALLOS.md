# Secretos y fallos

## El SPEED que lleva una vida

Hay dos SPEED iguales por fuera. Uno bombardea; el otro no, y al destruirlo **suelta un corazón que da una vida**. Es la única forma de ganarlas, y en todo el juego hay once.

![el corazón](../imagenes/speed_corazon.gif)

## La torreta que se suelta sola

Sin tocar nada, de vez en cuando la torreta sale volando o cae una granada.

![la torreta se suelta sola](../imagenes/torreta_sola.gif)

El juego le pide al chip de sonido que le diga cómo está el joystick, y luego lo lee. Si justo en medio entra la interrupción que hace sonar los efectos, el chip se queda apuntando a otra cosa, que vale cero. Y cero significa **todo apretado a la vez** (0xCE8E de `juego.asm`). En nuestro emulador pasa cada cinco o seis minutos. No lo hemos comprobado en un MSX de verdad.

## La vida extra a los 650.000 puntos, que no llega

El programa lleva una segunda cuenta de puntos solo para regalar una vida a los 650.000 (0xC5D6). Pero la cuenta principal **tiene el tope en ese mismo número**: la suma que llegaría se rechaza entera, antes de mirar la vida. Las dos valen siempre lo mismo, así que nunca se da.

Y si la suma es muy grande, el tope no la ve: con 640.000 puntos, coger un EXTRA de 50.000 deja 34.640.

## Las hojas del repaso están cruzadas

La tabla que dice qué es cada figura no casa con las hojas (0xAAC8 y 0xAB27):

| Se destruye | Se cobra como | Cobra | Su hoja dice |
|---|---|---|---|
| Una mina | artillero flotante | 6.000 | 2.500 |
| Un artillero | FLIP-FLIP | 4.000 | 6.000 |
| Un FLIP-FLIP | tres artilleros, uno por pieza | 18.000 | 4.000 |
| Una bomba de agua | mina | 2.500 | 2.000 |

**La hoja de la bomba de agua da siempre 0**: le han tocado los escombros, que no se rompen.

## Otros

- **Soltar STOP no quita la pausa.** Hay que apretar otra tecla.
- **Con el joystick, arriba suelta la torreta.** Al ordenar los bits, el de arriba se queda también en el sitio del segundo disparo. Puede ser un descuido o la forma de apañarse con un solo botón: el código no lo aclara.
- **Los avisos del salpicadero solo saben escribir letras.** «ESTAS MUERTO !!» se lee sin las admiraciones.
- **Al GH-121 se le cae el último 1** en su hoja: queda fuera de la ventana.
- **Doce avisos que no salen nunca**, y un «PRUEBA DE IMPRESION» olvidado. Están en [los textos](LOS-TEXTOS.html).
- **Restos de otros programas** detrás de las pantallas y en medio del juego. No sabemos de cuál.

No hemos encontrado mensajes escondidos, ni trucos, ni claves.
