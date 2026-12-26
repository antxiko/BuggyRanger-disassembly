#!/usr/bin/env python3
"""El juego puesto en la situacion que se quiera, con las direcciones del listado.

La fase, la zona y el punto de salida se escriben en 0xA928, 0xA929 y 0xA92A cuando el juego llega a prepara_zona (0xB792): desde ahi es el quien busca
el fondo, la lista y coloca el coche. Un tramo son 256 puntos del recorrido, y lo que sale en el tramo n aparece mientras se recorre el n - 1.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import HZ, TECLA_LIBRE, VUELTA, Maquina  # noqa: E402

FASE, ZONA, SALIDA, PUNTOS, PUNTOS_VIDA, VIDAS, ENERGIA, GASOLINA, GRANADAS, MUNICION, BALAS = (
    0xA928, 0xA929, 0xA92A, 0xA930, 0xA932, 0xA938, 0xA939, 0xA93A, 0xA93F, 0xA940, 0xA941)
RECORRIDO, VELOCIDAD, SUELTA, MUERTO, COCHE, TORRETA = 0xA943, 0xA945, 0xA947, 0xA948, 0xA956, 0xA972
COSAS, N_COSAS, TIROS, DESTRUIDOS = 0xA988, 20, 0xABB3, 0xAAA0


def pon16(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def suma(total, puntos):
    """0xC5C3: los puntos se guardan entre diez y no pasan de 64.999."""
    s = (total + puntos) & 0xFFFF
    return total if s >= 65000 else s


def tecla_suelta(g, *teclas):
    """Con el juego esperando una tecla: la aprieta y la suelta cuando la ha leido."""
    g.hasta_pc(TECLA_LIBRE)
    g.pulsa(*teclas)
    g.hasta_pc(0xE972)
    g.pulsa()


def empieza(g, zona=0, salida=0, rotulo=False):
    """Del menu a la partida. zona, de 0 a 5; salida, el punto del recorrido. Con rotulo se queda en FASE, ZONA y VIDAS."""
    tecla_suelta(g, "1")
    g.hasta_pc(0xB792)
    g.mem[FASE], g.mem[ZONA] = zona >> 1, zona & 1
    pon16(g, SALIDA, salida)
    g.hasta_pc(TECLA_LIBRE)
    if not rotulo:
        tecla_suelta(g, "1")
        g.hasta_pc(VUELTA)
    return g


def vuelta(g, n=1):
    for _ in range(n):
        g.hasta_pc(VUELTA)


def cosas(g):
    """[(ficha, figura, x en la ventana, altura, aguante, formacion)] de lo que hay."""
    r = []
    for i in range(N_COSAS):
        a = COSAS + 14 * i
        if g.mem[a]:
            x = (g.w(a + 1) - g.w(RECORRIDO)) & 0xFFFF
            r.append((a, g.mem[a], x - 65536 if x > 32767 else x, g.mem[a + 3], g.mem[a + 9], g.mem[a + 13]))
    return r


def vacia(g):
    """Quita lo que haya en pantalla y marca como salidos todos los grupos de la zona: despues solo sale lo que se pida."""
    for i in range(N_COSAS):
        g.mem[COSAS + 14 * i] = 0
    p = g.w(0xA92E)
    while g.mem[p] != 0xFF:
        g.mem[p] |= 0x80
        p += 1


def saca(g, formacion, x=256, altura=0):
    """Crea una formacion con la rutina del juego (0xBBE6), a x puntos del borde izquierdo de la ventana."""
    g.llama(0xBBE6, a=formacion, bc=altura, de=(g.w(RECORRIDO) + x) & 0xFFFF)


if __name__ == "__main__":
    g = empieza(Maquina().menu())
    for v in (2, 4, 8):
        t = g.ciclos
        n = 0
        while n < 20:
            g.mem[VELOCIDAD] = v
            vuelta(g)
            n += 1
        c = (g.ciclos - t) / n
        print("velocidad %d: %.0f ciclos por vuelta, %.1f ms, %.1f vueltas por segundo; %d cosas" % (v, c, 1000 * c / HZ, HZ / c, len(cosas(g))))
