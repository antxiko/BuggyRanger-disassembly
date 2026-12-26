#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py desde la cinta, comparado punto a punto con la VRAM del juego ejecutado (tools/maquina.py).

Uso: coteja.py [vueltas por zona]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import pintor as Q  # noqa: E402
from maquina import Maquina  # noqa: E402


def lo_pintado(g):
    """Las figuras de esta vuelta en el orden en que las pinta el juego (0xB6AA-0xB6B3): (figura, x, altura)."""
    r = g.w(P.RECORRIDO)

    def x(a):
        v = (g.w(a + 1) - r) & 0xFFFF
        return v - 65536 if v > 32767 else v

    def cosas(d):
        return [(g.mem[a], x(a), g.mem[a + 3]) for a in range(P.COSAS, P.COSAS + 14 * P.N_COSAS, 14) if g.mem[a] and g.mem[a + 7] == d]
    cx, cy = g.mem[0xA957], g.mem[0xA959]

    def pieza(a, s=1):
        return [(g.mem[a], g.w(a + 1) + cx * s, (g.mem[a + 3] + cy * s) & 255)] if g.mem[a] else []
    suelta = g.mem[P.SUELTA]
    o = cosas(0) + ([] if suelta else pieza(0xA972)) + pieza(0xA96B) + pieza(0xA95D) + pieza(0xA964) + (pieza(0xA972, 0) if suelta else [])
    return o + [(g.mem[a], x(a), g.mem[a + 3]) for a in range(P.TIROS, P.TIROS + 56, 7) if g.mem[a]] + cosas(1)


def ventana_vram(g):
    v = np.frombuffer(bytes(g.vram), np.uint8)[0x100:0xC00].reshape(11, 32, 8)
    return np.unpackbits(v.transpose(0, 2, 1).reshape(88, 32), axis=1)[:, 8:248]


def partidas(g, menu, vueltas=200):
    """Las seis zonas, a cinco velocidades. Devuelve (ventanas, distintas, puntos distintos)."""
    n = mal = pts = 0
    for z in range(6):
        g.vuelve(menu)
        P.empieza(g, z)
        for k in range(vueltas):
            g.mem[P.VELOCIDAD], g.mem[P.ENERGIA], g.mem[P.GASOLINA] = (2, 3, 5, 7, 8)[k % 5], 255, 63
            g.hasta_pc(0xB6A4)
            q, r = lo_pintado(g), g.w(P.RECORRIDO)
            g.hasta_pc(0xB6B9)
            d = int((Q.ventana(z, r, q)[:, 8:248] != ventana_vram(g)).sum())
            n, mal, pts = n + 1, mal + (d > 0), pts + d
    return n, mal, pts


def cargas():
    """Las dos pantallas de carga: puntos distintos en cada una."""
    g, r = Maquina(), []
    g.carga(0x8829)
    r.append(int((Q.pantalla_carga(1) != g.indices()).sum()))
    g.lee_cinta(0x8830)
    g.lee_cinta(0x8829)
    r.append(int((Q.pantalla_carga(2) != g.indices()).sum()))
    return r


def salpicaderos(g, menu):
    """La pantalla entera con doce estados del salpicadero."""
    mal = 0
    casos = [(m, e, b, c) for m in (0, 1) for e, b, c in ((255, 127, 63), (200, 90, 40), (131, 64, 33), (60, 31, 20), (17, 9, 3), (4, 0, 1))]
    for m, e, b, c in casos:
        g.vuelve(menu)
        P.empieza(g, 3)
        g.hasta_pc(0xB6B9)
        g.mem[P.MUNICION], g.mem[P.ENERGIA], g.mem[P.BALAS], g.mem[P.GASOLINA], g.mem[0xC6BB] = m, e, b, c, 0
        g.llama(0xC79C)                                          # fuera el aviso GET READY
        g.llama(0xB7D4)
        v = np.zeros((88, 256), np.uint8)
        v[:, 8:248] = ventana_vram(g)
        mal += int((Q.salpicadero(m, e, b, c, v) != g.indices()).sum())
    return len(casos), mal


def hojas(g, menu):
    """Las once hojas del repaso, con 0 a 10 destruidos de cada tipo."""
    g.vuelve(menu)
    P.empieza(g, 1)
    g.hasta_pc(0xB6B9)
    for k in range(11):
        g.mem[P.DESTRUIDOS + 1 + k] = k
    P.pon16(g, P.PUNTOS, 0)
    g.mem[P.FASE] = 1                                             # dentro del final de una fase
    sp = g.z.sp - 2
    g.mem[sp], g.mem[sp + 1], g.z.sp, g.z.pc = 0x87, 0xC4, sp, 0xB136
    total = mal = 0
    for k in range(11):
        g.hasta_pc(P.TECLA_LIBRE)
        for _ in range(k):
            total = P.suma(total, F.w(0xAB27 + 7 * k + 5))
        mal += int((Q.hoja(k, k, total)[:, 8:248] != ventana_vram(g)).sum())
        g.pulsa("1")
        g.hasta_pc(0xE972)
        g.pulsa()
    return mal, total, g.w(P.PUNTOS)


def menus(g, menu):
    g.vuelve(menu)
    l = np.zeros((88, 256), np.uint8)
    Q.escribe(l, F.texto(0xEA3F))
    return int((l[:, 8:248] != ventana_vram(g)).sum())


def main():
    print("pantallas de carga, puntos distintos: %s" % cargas())
    g = Maquina().menu()
    m = g.guarda()
    print("menu, puntos distintos: %d" % menus(g, m))
    print("salpicadero, estados y puntos distintos: %d, %d" % salpicaderos(g, m))
    print("hojas del repaso, puntos distintos: %d; total %d, y el del juego %d" % hojas(g, m))
    print("partida, ventanas, ventanas distintas y puntos distintos: %d, %d, %d" % partidas(g, m, int(sys.argv[1]) if len(sys.argv) > 1 else 200))


if __name__ == "__main__":
    main()
