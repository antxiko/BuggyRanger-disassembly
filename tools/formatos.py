#!/usr/bin/env python3
"""Los formatos de Buggy Ranger, leidos de los ficheros de la cinta (work/*.raw). Sin librerias.

Las direcciones son las de los listados. Cada funcion dice que rutina del juego lee lo mismo.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
ORG = 0x5EEC
FONDO, FIGURAS = 0x5EEC, 0x6D6C        # donde empiezan los dibujos del fondo (0xC037) y las figuras (0xC028)
ANCHO, ALTO = 240, 88                  # la ventana del juego


def crudo(m):
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        return f.read()


D = crudo("juego") if os.path.exists(os.path.join(W, "juego.raw")) else b""


def b(a):
    return D[a - ORG]


def w(a):
    return b(a) | b(a + 1) << 8


def s8(v):
    return v - 256 if v > 127 else v


def tabla(a, n, base=0):
    return [(w(a + 2 * i) + base) & 0xFFFF for i in range(n)]


N_FONDO, N_FIGURAS, N_BLOQUES, N_GRUPOS, N_FORMACIONES, N_GUIONES, N_TEXTOS, N_CLASES = 72, 99, 27, 46, 72, 127, 35, 81


def dibujo_fondo(i):
    """(alto, columnas, lineas de arriba abajo) del dibujo de fondo i, contando desde 1 como el juego (0xC02F)."""
    a = 0xD0ED + 4 * (i - 1)
    h, c, p = b(a + 2), b(a + 3), FONDO + w(a)
    return h, c, [[b(p + x * h + (h - 1 - y)) for x in range(c)] for y in range(h)]


def figura(i):
    """(alto, columnas, tinta, mascara) de la figura i, contando desde 1 (0xC020). Con mascara 1 se ve el fondo."""
    a = 0xCF61 + 4 * (i - 1)
    h, c, p = b(a + 2), b(a + 3), FIGURAS + w(a)
    t = [[b(p + 2 * (x * h + (h - 1 - y))) for x in range(c)] for y in range(h)]
    m = [[b(p + 2 * (x * h + (h - 1 - y)) + 1) for x in range(c)] for y in range(h)]
    return h, c, t, m


def bloque(i):
    """Lo que lleva el bloque de fondo i, de 256 puntos de ancho: (dibujo, x, altura) (0xCF0B)."""
    p, r = 0x9F7E + w(0x9F7E + 2 * i), []
    while b(p):
        r.append((b(p), b(p + 1), b(p + 2)))
        p += 3
    return r


def zona(z):
    """Los bloques y los grupos de la zona z, 0 a 5 (0xB7E1)."""
    m, g = w(0xD20D + 2 * z), w(0xD21B + 2 * z)
    gr = []
    while b(g + len(gr)) != 0xFF:
        gr.append(b(g + len(gr)))
    return [b(m + i) for i in range(len(gr) + 5)], gr


def grupo(i):
    """Lo que sale: (formacion, x, True si sale por detras) (0xBBC6)."""
    p, r = w(0xD2E0 + 2 * i), []
    while b(p):
        r.append((b(p) & 0x7F, b(p + 1), bool(b(p) & 0x80)))
        p += 2
    return r


def formacion(i):
    """(guion, x, altura) de cada cosa de la formacion i (0xBBE6)."""
    p, r = w(0xD450 + 2 * i), []
    while True:
        r.append((b(p) & 0x7F, b(p + 1), b(p + 2)))
        if not b(p) & 0x80:
            return r
        p += 3


def guion(i, tope=400):
    """Los pasos del guion de movimiento i: (cuadros, figura, dx, altura, cae) hasta el 0 o el salto (0xBEB7, 0xBED7)."""
    p, r = w(0xD8CD + 2 * i), []
    while len(r) < tope:
        v = b(p)
        if v & 0x80:
            return r, v & 0x7F
        if not v & 0x3F:
            return r, None
        r.append((v & 0x3F, b(p + 1), s8(b(p + 2)), s8(b(p + 3)), bool(v & 0x40)))
        p += 4
    return r, None


def clase(i):
    """Lo que es cada cosa: los cuatro bytes de la tabla 0xD629 (0xBC94)."""
    a = 0xD629 + 2 + w(0xD629) * (i - 1)
    v = [b(a + k) for k in range(4)]
    return {"figura": v[0] & 0x7F, "delante": v[0] >> 7, "conducta1": v[1] & 15, "conducta2": 16 + (v[1] >> 4), "aguante": v[2] & 15, "dano": v[2] >> 4, "muerte": v[3]}


def caja(i):
    """La caja de choque de la figura i: (x, altura, ancho, alto) (0xC00A)."""
    a = 0xE284 + 2 + w(0xE284) * (i - 1)
    return b(a), b(a + 1), b(a + 2), b(a + 3)


def texto(a):
    """[(fila, columna, texto)] de una lista de textos (0xABEE)."""
    r, f, c, s = [], None, None, ""
    while b(a):
        if b(a) == 0x16:
            if s:
                r.append((f, c, s))
            f, c, s = b(a + 1), b(a + 2), ""
            a += 3
        else:
            s += chr(b(a))
            a += 1
    if s:
        r.append((f, c, s))
    return r


def mensaje(i):
    return w(0xE412 + 2 * i)


def ascii_(filas):
    return ["".join("#" if v & (0x80 >> k) else "." for v in f for k in range(8)) for f in filas]


# lo que crea cada conducta: las formaciones que piden 0xC3F5-0xC417
CREA = {0x12: (25,), 0x13: (26,), 0x14: (27,), 0x15: (25, 26, 27), 0x16: (28,), 0x17: (29,)}


def alcance():
    """Lo que puede salir en las seis zonas, siguiendo las tablas: grupos, formaciones, guiones, clases, figuras, bloques y dibujos del fondo."""
    G, FO, GU, CL, FI, BL, DI = (set() for _ in range(7))

    def g_(i):
        while i is not None and i not in GU:
            GU.add(i)
            pasos, sig = guion(i)
            for _n, f, _x, _y, _c in pasos:
                if f & 0x80:
                    c_(f & 0x7F)
                elif f and f != 0x7F:
                    FI.add(f)
            i = sig

    def c_(i):
        if i in CL:
            return
        CL.add(i)
        c = clase(i)
        FI.add(c["figura"])
        if c["muerte"]:
            g_(c["muerte"])
        for f in CREA.get(c["conducta2"], ()):
            f_(f)

    def f_(i):
        if i in FO:
            return
        FO.add(i)
        for g, _x, _y in formacion(i):
            g_(g)
    for z in range(6):
        m, gr = zona(z)
        for i in gr:
            G.add(i)
            for f, _x, _d in grupo(i):
                f_(f)
        BL.update(m[:len(gr) + 1])
    for i in BL:
        DI.update(d for d, _x, _y in bloque(i))
    return G, FO, GU, CL, FI, BL, DI
