#!/usr/bin/env python3
"""Lo que pinta el juego, hecho aqui desde los ficheros de la cinta y sin ejecutarlo: transcribe las rutinas de juego.asm que dice cada funcion.
tools/coteja.py lo compara con la VRAM.

El lienzo es una tabla de 88 x 256 con 1 en la tinta; la fila 0 es la de arriba. La ventana ensena las columnas 8 a 247.
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

ALTO = F.ALTO
_FIG, _FON = {}, {}


def bits(filas):
    return np.unpackbits(np.array(filas, np.uint8), axis=1)


def fig(i):
    """(tinta, mascara) de una figura: donde la mascara es 1 se ve lo de detras."""
    if i not in _FIG:
        _h, _c, t, m = F.figura(i)
        _FIG[i] = bits(t), bits(m)
    return _FIG[i]


def fondo(i):
    if i not in _FON:
        _FON[i] = bits(F.dibujo_fondo(i)[2])
    return _FON[i]


def _corta(l, x, y, h, w):
    """El trozo que cae dentro de l, con la altura y contada desde abajo."""
    H, W = l.shape
    f0 = H - y - h
    a, b_, c, d = max(f0, 0), min(f0 + h, H), max(x, 0), min(x + w, W)
    return (a, b_, c, d, a - f0, c - x) if a < b_ and c < d else None


def pon_figura(l, i, x, y):
    """0xBFF3: la figura i con su esquina de abajo a la izquierda en (x, y)."""
    t, m = fig(i)
    r = _corta(l, x, y, *t.shape)
    if r:
        a, b_, c, d, f, k = r
        s = np.s_[f:f + b_ - a, k:k + d - c]
        l[a:b_, c:d] = l[a:b_, c:d] & m[s] | t[s]


def pon_fondo(l, i, x, y):
    """0xCF49: el dibujo i del fondo; tapa lo que hubiera."""
    t = fondo(i)
    r = _corta(l, x, y, *t.shape)
    if r:
        a, b_, c, d, f, k = r
        l[a:b_, c:d] = t[f:f + b_ - a, k:k + d - c]


def pon_bloque(l, n, x):
    """0xCF0B: las piezas de un bloque."""
    for i, px, y in F.bloque(n):
        pon_fondo(l, i, x + px, y)


def zona_entera(z, tramos=None):
    """El fondo de una zona, seguido."""
    m, gr = F.zona(z)
    n = tramos or len(gr) + 1
    l = np.zeros((ALTO, 256 * n + 256), np.uint8)
    for k in range(n):
        pon_bloque(l, m[k], 256 * k)
    return l[:, :256 * n]


def ventana(z, recorrido, figuras=()):
    """0xCE96 y lo que va encima: el fondo desde ese punto y una lista de (figura, x, altura)."""
    m, _g = F.zona(z)
    l = np.zeros((ALTO, 768), np.uint8)
    k, r = recorrido >> 8, recorrido & 255
    pon_bloque(l, m[k], 0)
    if k + 1 < len(m):
        pon_bloque(l, m[k + 1], 256)
    l = l[:, r:r + 256].copy()
    for i, x, y in figuras:
        pon_figura(l, i, x, y)
    return l


# ------------------------------------------------------------------ el salpicadero
TINTA, PAPEL = F.crudo("portada1")[0xAC:0xB4] if F.D else b"", F.crudo("portada1")[0xB4:0xBC] if F.D else b""


def pantalla_carga(n):
    """0x8811 de portada1.asm y portada2.asm: la pantalla de un Spectrum en colores del MSX."""
    d = F.crudo("portada%d" % n)[0x100:0x100 + 6912]
    p = np.zeros((192, 256), np.uint8)
    for y in range(192):
        f = np.frombuffer(d[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2:][:32], np.uint8)
        at = d[6144 + (y >> 3) * 32:][:32]
        ti = np.repeat(np.array([TINTA[a & 7] >> 4 for a in at], np.uint8), 8)
        pa = np.repeat(np.array([PAPEL[a >> 3 & 7] for a in at], np.uint8), 8)
        p[y] = np.where(np.unpackbits(f), ti, pa)
    return p


def _casilla(p, y, x, h, byte, at):
    """Ocho puntos en la linea y, columna x, con los colores que ya tiene ahi el salpicadero."""
    a = at[(y >> 3) * 32 + x]
    ti, pa = TINTA[a & 7] >> 4, PAPEL[a >> 3 & 7]
    for k in range(8):
        p[y, x * 8 + k] = ti if byte & 0x80 >> k else pa


def salpicadero(municion=0, energia=255, balas=127, combustible=63, ventana_=None, tinta=1, papel=15, flechas=(2, 2)):
    """La pantalla de la partida: el salpicadero de la cinta con los depositos (0xC855), la municion (0xC812), la barra (0xAC21) y la ventana.
    flechas, el color de Spectrum de la de la izquierda y la de la derecha: 2, rojo, o 7, blanco (0xC726)."""
    p = pantalla_carga(2)
    at = F.crudo("portada2")[0x100 + 6144:0x100 + 6912]
    for c, x in zip(flechas, (2, 25)):                           # fila 14, cinco casillas (0xC70F y 0xC71F)
        z = p[112:120, 8 * x:8 * x + 40]
        d = np.unpackbits(np.array([[F.crudo("portada2")[0x100 + ((y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | k)] for k in range(x, x + 5)]
                                    for y in range(112, 120)], np.uint8), axis=1)
        z[:] = np.where(d, F.b(0xCB71 + c), F.b(0xCB71))
    ic = 0xB0D0 if municion else 0xB0B8
    for y in range(8):
        for x in range(3):
            _casilla(p, 162 + y, 2 + x, 1, F.b(ic + 3 * y + x), at)
    for v, col in ((balas >> 1, 17), (combustible, 21)):
        a = 0xB0E8 + 2 * (16 - (v >> 2 & 15))
        for y in range(21):
            for x in range(2):
                _casilla(p, 125 + y, col + x, 1, F.b(a + 2 * y + x), at)
    e = energia >> 2
    for x in range(8):
        n = min(8, max(0, e - 8 * x))
        for y in range(8):
            _casilla(p, 164 + y, 18 + x, 1, 0xFF00 >> n & 0xFF, at)
    if ventana_ is not None:
        p[8:96, 8:248] = np.where(ventana_[:, 8:248], tinta, papel)
    return p


# ------------------------------------------------------------------ las letras
def letra(l, c, fila, col):
    """0xCDAF: una letra en el lienzo; las filas van de 0 a 10 y las columnas, de 0 a 31."""
    a = 0xADE0 + 8 * ord(c)
    l[8 * fila:8 * fila + 8, 8 * col:8 * col + 8] = bits([[F.b(a + y)] for y in range(8)])


def escribe(l, textos):
    """0xABEE: una lista de (fila, columna, texto)."""
    for f, c, t in textos:
        for k in t:
            letra(l, k, f, c)
            c += 1
            if c == 32:
                f, c = min(f + 1, 10), 0


def hoja(n, cuantos=None, total=0):
    """0xB156: la hoja n, 0 a 10, del repaso de lo destruido."""
    a = 0xAB27 + 7 * n
    l = np.zeros((ALTO, 256), np.uint8)
    if F.b(a):
        pon_figura(l, F.b(a), F.w(a + 1), F.b(a + 3))
    else:
        p = F.w(a + 1)
        while F.b(p):
            pon_figura(l, F.b(p), F.w(p + 1), F.b(p + 3))
            p += 4
    escribe(l, F.texto(F.mensaje(F.b(a + 4))))
    if cuantos is not None:
        escribe(l, [(0, 1, "PARCIAL: %05d0" % (cuantos * F.w(a + 5) & 0xFFFF)), (1, 1, "TOTAL:   %05d0" % total)])
    return l
