#!/usr/bin/env python3
"""Los fallos y rarezas leidos en el listado, comprobados ejecutando el juego. Cada funcion devuelve lo medido; tests/test_juego.py lo fija."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from maquina import TECLA_LIBRE, VUELTA, Maquina  # noqa: E402


def mando(g, m):
    """Lo que da lee_mandos (0xCDFB) con cada linea del mando: bit 5, disparo 2; 4, izquierda; 3, derecha; 2, abajo; 1, arriba; 0, disparo 1."""
    r = {}
    for k, n in enumerate(("arriba", "abajo", "izquierda", "derecha", "boton A", "boton B")):
        g.vuelve(m)
        P.empieza(g)
        g.z.iff = 0
        g.palanca[:] = bytes([0xFF ^ 1 << k] * 2)
        g.llama(0xCDFB)
        r[n] = g.z.e & 0x3F
        g.palanca[:] = bytes([255, 255])
    return r


def fantasma(g, m, vueltas=1000):
    """En que vuelta de la fase 2, sin tocar nada, el mando sale con todo apretado, y que hace el coche: (vuelta, leido, torreta suelta, balas)."""
    g.vuelve(m)
    P.empieza(g, 2)
    n = 0
    while n < vueltas:
        p = g.hasta_pc(VUELTA, 0xCE92)
        if p == VUELTA:
            n += 1
        elif g.z.a != 0xFF:
            leido, ciclos = g.z.a, g.ciclos
            P.vuelta(g)
            return n, leido, g.mem[P.SUELTA], g.mem[P.BALAS], ciclos
    return None


def cuenta(g, m, figuras=(35, 36, 37, 78, 39, 79, 66, 54, 57, 59, 77, 46, 30, 38, 67)):
    """{figura: (tipo, hoja con que se puntua, hoja donde se dibuja)}, llamando a cuenta_destruido (0xC65B)."""
    r = {}
    propia = {}
    for h in range(11):
        a = 0xAB27 + 7 * h
        if F.b(a):
            propia[F.b(a)] = h
        else:
            p = F.w(a + 1)
            while F.b(p):
                propia.setdefault(F.b(p), h)
                p += 4
    propia[39] = 4
    for f in figuras:
        g.vuelve(m)
        P.empieza(g)
        g.llama(0xC65B, a=f)
        t = next(i for i in range(40) if g.mem[P.DESTRUIDOS + i])
        r[f] = (t, t - 1, propia.get(f))
    return r


def puntos(g, m, casos=((64000, 500), (64000, 1000), (64900, 500), (64000, 5000), (60000, 10000))):
    """[(habia, se suman, quedan, vidas)] llamando a suma_puntos (0xC5C3)."""
    r = []
    for a, b in casos:
        g.vuelve(m)
        P.empieza(g)
        P.pon16(g, P.PUNTOS, a)
        P.pon16(g, P.PUNTOS_VIDA, a)
        g.llama(0xC5C3, de=b)
        r.append((a, b, g.w(P.PUNTOS), g.mem[P.VIDAS]))
    return r


def vida_nunca(g, m):
    """Con las dos cuentas iguales, como las deja el juego, prueba todas las sumas de los premios y las hojas desde muchos totales: alguna da vida?"""
    g.vuelve(m)
    P.empieza(g)
    vidas = 0
    for t in range(0, 65000, 500):
        for b in (100, 200, 250, 400, 500, 600, 1000, 5000, 7000, 10000):
            P.pon16(g, P.PUNTOS, t)
            P.pon16(g, P.PUNTOS_VIDA, t)
            g.mem[P.VIDAS] = 3
            g.llama(0xC5C3, de=b)
            assert g.w(P.PUNTOS) == g.w(P.PUNTOS_VIDA)
            vidas += g.mem[P.VIDAS] != 3
    return vidas


def seguir(g, m):
    """ESC en plena partida y CONTINUAR: (recorrido, energia) antes y despues."""
    g.vuelve(m)
    P.empieza(g, 2, 0x500)
    P.vuelta(g, 30)
    g.mem[P.ENERGIA] = 77
    a = g.w(P.RECORRIDO), g.mem[P.ENERGIA]
    g.pulsa("ESC")
    g.hasta_pc(0xE94A)
    g.pulsa()
    P.tecla_suelta(g, "2")
    P.tecla_suelta(g, "1")
    g.hasta_pc(VUELTA)
    return a, (g.w(P.RECORRIDO), g.mem[P.ENERGIA])


def deposito(g, m):
    """Cuantas vueltas dura el combustible, sin tocar nada."""
    g.vuelve(m)
    P.empieza(g)
    P.vacia(g)
    n = 0
    while not g.mem[P.MUERTO]:
        P.vuelta(g)
        n += 1
        P.pon16(g, P.RECORRIDO, 0x20)
        g.mem[P.ENERGIA] = 255
    return n


def paso(g, m, formacion, suelta, tiros=False, vueltas=150):
    """El coche contra una formacion, con la torreta puesta o suelta: (lo avanzado, la energia perdida, lo que queda de la formacion)."""
    g.vuelve(m)
    P.empieza(g, 0, 0x100)
    P.vacia(g)
    g.mem[P.VELOCIDAD] = 6
    P.saca(g, formacion, 256, 0)
    if suelta:
        g.pulsa("disparo2")
        P.vuelta(g)
        g.pulsa()
    a, e = g.w(P.RECORRIDO), 0
    for k in range(vueltas):
        g.mem[P.ENERGIA] = 255
        g.pulsa(*(("disparo1",) if tiros and k % 2 == 0 else ()))
        g.mem[P.BALAS] = 127
        g.hasta_pc(0xB6D3)
        e += 255 - g.mem[P.ENERGIA]
        P.vuelta(g)
    g.pulsa()
    return g.w(P.RECORRIDO) - a, e, len(P.cosas(g))


def pausa(g, m, veces=20):
    """STOP apretado y soltado en momentos distintos: en cuantos casos sigue parado un segundo despues, y si otra tecla lo reanuda siempre."""
    parado = sigue = 0
    for k in range(veces):
        g.vuelve(m)
        P.empieza(g)
        P.vuelta(g, 2)
        g.pulsa("STOP")
        g.hasta_pc(0xE965)
        for _ in range(5):
            g.un_cuadro()
        g.hasta_pc(0xCE5D)
        for _ in range(37 * k):                                  # se suelta en un punto distinto del repaso de teclas
            g.hasta_pc(0xCE5D)
        g.pulsa()
        a, r = g.w(P.RECORRIDO), None
        for _ in range(50):
            r = r or g.un_cuadro(VUELTA)
        parado += r is None
        if r is None:
            g.pulsa("1")
            g.hasta_pc(VUELTA)
            g.pulsa()
            sigue += 1
        assert g.w(P.RECORRIDO) - a < 10
    return parado, sigue, veces


def corazon(g, m):
    """Al destruir el SPEED que llega por detras (formacion 65) queda en su sitio un corazon; con los otros, no."""
    r = {}
    for f in (9, 65):
        g.vuelve(m)
        P.empieza(g, 0, 0x100)
        P.vacia(g)
        P.saca(g, f, 60, 0)
        P.vuelta(g, 2)
        a = next(k[0] for k in P.cosas(g) if k[1] == 77)
        g.llama(0xC575, ix=a)
        P.vuelta(g, 3)
        r[f] = g.mem[a]
    return r


if __name__ == "__main__":
    g = Maquina().menu()
    m = g.guarda()
    print("mando:", {k: format(v, "06b") for k, v in mando(g, m).items()})
    print("fantasma:", fantasma(g, m))
    print("cuenta:", cuenta(g, m))
    print("puntos:", puntos(g, m))
    print("vidas por puntos en %d sumas: %d" % (130 * 10, vida_nunca(g, m)))
    print("ESC y CONTINUAR:", seguir(g, m))
    print("combustible, vueltas:", deposito(g, m))
    for t, f in (("la via elevada", 36), ("el muro", 17)):
        print(t, "con la torreta puesta:", paso(g, m, f, False, True), " suelta:", paso(g, m, f, True))
    print("STOP:", pausa(g, m))
    print("figura tras destruir cada SPEED:", corazon(g, m))
