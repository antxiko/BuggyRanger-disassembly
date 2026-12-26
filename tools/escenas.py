#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo), con las teclas pulsadas por el
guion. Para llegar a cada escena se escribe en la memoria la situacion de partida; TOCADO dice que en cada una.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import TECLA_LIBRE, VUELTA, Maquina  # noqa: E402

BASE = {}
DIR = {1: ("derecha",), 2: ("derecha", "arriba"), 3: ("arriba",), 4: ("izquierda", "arriba"), 5: ("izquierda",), 6: ("izquierda", "abajo"), 7: ("abajo",),
       8: ("derecha", "abajo")}


class Camara:
    def __init__(self, g):
        self.g, self.im, self.t, self.k = g, [], [], 0

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1, *teclas, energia=None):
        for _ in range(n):
            self.g.pulsa(*teclas)
            if energia:
                self.g.mem[P.ENERGIA] = energia
            self.hasta(VUELTA)
        self.g.pulsa()

    def tecla(self, *t):
        """Aprieta cuando el juego espera una tecla y la suelta cuando la ha leido."""
        self.hasta(TECLA_LIBRE)
        self.g.pulsa(*t)
        self.hasta(0xE972)
        self.g.pulsa()

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def en_el_menu():
    g = BASE.get("g") or BASE.setdefault("g", Maquina().menu())
    BASE.setdefault("menu", g.guarda())
    g.vuelve(BASE["menu"])
    g.pulsa()
    return g


def jugando(zona=0, salida=0, sola=True, velocidad=4):
    """La partida en ese punto; sola, sin que salga lo de la lista."""
    g = P.empieza(en_el_menu(), zona, salida)
    if sola:
        P.vacia(g)
    g.mem[P.VELOCIDAD] = velocidad
    g.mem[0xC6BB] = 0                                             # sin el GET READY del principio
    g.llama(0xC79C)
    P.vuelta(g)
    return g


# ------------------------------------------------------------------ el menu y los rotulos
def menu():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(50)
    c.tecla("3")
    for t in "OPAQ":
        c.hasta(TECLA_LIBRE)
        c.cuadros(25)
        c.tecla(t)
        c.cuadros(8)
    for t in ("disparo1", "M"):
        c.hasta(TECLA_LIBRE)
        c.cuadros(25)
        c.tecla(t)
        c.cuadros(8)
    c.cuadros(50)
    return c


def empezar():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(40)
    c.tecla("1")
    c.cuadros(80)
    c.tecla("1")
    c.vueltas(45)
    return c


# ------------------------------------------------------------------ el coche
def correr():
    """Acelera hasta 8 y frena."""
    g = jugando(4, 0x380, velocidad=2)
    c = Camara(g)
    c.vueltas(4)
    c.vueltas(16, "derecha")
    c.vueltas(6)
    c.vueltas(8, "izquierda")
    c.vueltas(4)
    return c


def saltos():
    """El salto en el sitio y los tres saltos hacia delante, a velocidad 1, 4 y 8."""
    g = jugando(4, 0x700, velocidad=1)
    c = Camara(g)
    c.vueltas(2)
    for v, t in ((2, DIR[3]), (1, DIR[2]), (4, DIR[2]), (8, DIR[2])):
        g.mem[P.VELOCIDAD] = v
        c.vueltas(2, *t)
        c.vueltas(18)
    return c


def dispara(c, d, n, cada=3, energia=None):
    """n tiros en la direccion d; la torreta gira primero."""
    g = c.g
    for _ in range(n):
        if d and g.mem[P.TORRETA] != d:
            c.vueltas(1, *DIR[d], energia=energia)
        c.vueltas(1, "disparo1", energia=energia)
        c.vueltas(cada - 1, energia=energia)


def disparos():
    """Las cinco direcciones de la torreta en el coche, con balas y con bolas."""
    g = jugando(2, 0x100, velocidad=2)
    c = Camara(g)
    for m in (0, 1):
        g.mem[P.MUNICION] = m
        g.llama(0xC812)
        for d in (1, 2, 3, 4, 5):
            dispara(c, d, 1, 5)
    return c


def torreta():
    """La torreta sale, da la vuelta apuntando a los ocho lados, el coche tira dos granadas y se vuelve a acoplar."""
    g = jugando(2, 0x100, velocidad=2)
    g.mem[P.GRANADAS] = 10
    c = Camara(g)
    c.vueltas(3)
    c.vueltas(1, "disparo2")
    c.vueltas(10)
    c.vueltas(6, "derecha")
    for d in (2, 1, 8, 7, 6, 5, 4, 3):
        c.vueltas(2, *DIR[d])
        c.vueltas(1, "disparo1")
        c.vueltas(1)
    for _ in range(2):
        c.vueltas(1, "disparo2")
        c.vueltas(7)
    # vuelta a casa: se apunta a cada lado hasta quedar encima del asiento
    for _ in range(60):
        if not g.mem[P.SUELTA]:
            break
        dx = g.mem[0xA973] - g.mem[0xA957] - g.mem[0xA97A]
        dy = g.mem[0xA975] - g.mem[0xA959] - g.mem[0xA97C]
        t = [] if abs(dx) < 8 else ["izquierda" if dx > 0 else "derecha"]
        t += [] if abs(dy) < 8 else ["abajo" if dy > 0 else "arriba"]
        c.vueltas(1, *(t or ["abajo"]))
    c.vueltas(8)
    return c


# ------------------------------------------------------------------ lo que sale
def cosa(formacion, x=250, altura=0, zona=0, salida=0x100, velocidad=4, antes=10, d=1, tiros=0, cada=3, cola=10, bolas=0, energia=255):
    """Sale una formacion, el coche sigue y tira si se dice."""
    g = jugando(zona, salida, velocidad=velocidad)
    g.mem[P.MUNICION] = bolas
    g.llama(0xC812)
    P.saca(g, formacion, x, altura)
    c = Camara(g)
    c.vueltas(antes, energia=energia)
    dispara(c, d, tiros, cada, energia)
    c.vueltas(cola, energia=energia)
    return c


def lleva(c, x=None, y=None, energia=255):
    """La torreta suelta, con las direcciones, hasta quedar a menos de 8 puntos de ese sitio."""
    g = c.g
    for _ in range(60):
        dx = g.mem[0xA973] - (g.mem[0xA973] if x is None else x())
        dy = g.mem[0xA975] - (g.mem[0xA975] if y is None else y)
        if abs(dx) < 8 and abs(dy) < 8:
            return
        q = [] if abs(dx) < 8 else ["izquierda" if dx > 0 else "derecha"]
        c.vueltas(1, *(q + ([] if abs(dy) < 8 else ["abajo" if dy > 0 else "arriba"])), energia=energia)
    raise RuntimeError("la torreta no llega")


def suelta(formacion, x, altura_torreta, d=1, tiros=12, cada=2, velocidad=2, sobre=None, aguante=None, cola=12, antes=10):
    """La torreta se suelta, baja o sube a esa altura y tira."""
    g = jugando(0, 0x100, velocidad=velocidad)
    P.saca(g, formacion, x, 0)
    c = Camara(g)
    c.vueltas(1, "disparo2", energia=255)
    c.vueltas(antes, energia=255)
    if aguante:
        for f in P.cosas(g):
            g.mem[f[0] + 9] = aguante
    lleva(c, sobre and (lambda: sobre(g)), altura_torreta)
    dispara(c, d, tiros, cada, 255)
    c.vueltas(cola, energia=255)
    return c


def x_de(figuras):
    """La x en la ventana de la primera cosa con una de esas figuras, mas 10."""
    def f(g):
        return next((max(24, k[2] + 10) for k in P.cosas(g) if k[1] in figuras), g.mem[0xA973])
    return f


def premios():
    """Los seis que se cogen con la torreta, a la altura en que la lleva el coche."""
    g = jugando(2, 0x100, velocidad=8)
    g.mem[P.ENERGIA], g.mem[P.VIDAS] = 60, 3
    c = Camara(g)
    for f in (40, 41, 45, 46, 47, 48):
        P.saca(g, f, 250, 229 if f < 42 else 20)
        for _ in range(60):
            c.vueltas(1)
            if not [k for k in P.cosas(g) if k[2] > 30]:
                break
        c.vueltas(2)
    assert g.mem[P.VIDAS] == 4 and g.mem[P.GRANADAS] == 10 and g.w(P.PUNTOS) == 5000
    return c


def depositos():
    """El bidon, los misiles y el barril: con el coche."""
    g = jugando(0, 0x100, velocidad=6)
    g.mem[P.GASOLINA], g.mem[P.BALAS] = 6, 10
    c = Camara(g)
    for f in (44, 43, 42):
        P.saca(g, f, 256, 0)
        for _ in range(60):
            c.vueltas(1)
            if not P.cosas(g):
                break
        c.vueltas(4)
    return c


# ------------------------------------------------------------------ como acaba
def muerte():
    g = jugando(0, 0x100, velocidad=3)
    g.mem[P.ENERGIA] = 8
    P.saca(g, 15, 150, 0)
    c = Camara(g)
    c.hasta(TECLA_LIBRE)
    c.cuadros(60)
    return c


def sin_combustible():
    g = jugando(0, 0x100, velocidad=6)
    g.mem[P.GASOLINA], g.mem[0xA93B] = 21, 20
    c = Camara(g)
    c.vueltas(45)
    g.mem[P.GASOLINA] = 1
    c.hasta(TECLA_LIBRE)
    c.cuadros(30)
    return c


def game_over():
    g = jugando(0, 0x100, velocidad=3)
    g.mem[P.ENERGIA], g.mem[P.VIDAS] = 0, 1
    c = Camara(g)
    c.hasta(TECLA_LIBRE)
    c.cuadros(80)
    c.tecla("1")
    c.cuadros(40)
    return c


def zona_siguiente():
    g = jugando(0, 0x19E0, sola=False, velocidad=6)
    c = Camara(g)
    c.hasta(TECLA_LIBRE)
    c.cuadros(70)
    c.tecla("1")
    c.vueltas(10)
    return c


def repaso():
    """El final de la fase 1 con algo destruido de cada tipo."""
    g = jugando(1, 0x1700 - 0x40, sola=False, velocidad=6)
    for k, n in enumerate((4, 3, 0, 2, 1, 5, 3, 2, 1, 1, 1)):
        g.mem[P.DESTRUIDOS + 1 + k] = n
    c = Camara(g)
    c.hasta(0xC46A)
    c.hasta(TECLA_LIBRE)
    c.cuadros(50)
    c.tecla("1")
    for _ in range(11):
        c.hasta(TECLA_LIBRE)
        c.cuadros(20)
        c.tecla("1")
    c.hasta(TECLA_LIBRE)
    c.cuadros(50)
    return c


def final():
    """El final de la fase 3: el ultimo punto del recorrido, el repaso y el mensaje."""
    g = jugando(5, 0x2100, sola=False, velocidad=6)
    c = Camara(g)
    c.hasta(0xC46A)
    c.hasta(TECLA_LIBRE)
    c.cuadros(50)
    c.tecla("1")
    for _ in range(11):
        c.tecla("1")
    c.hasta(0xC495)
    c.hasta(TECLA_LIBRE)
    c.cuadros(120)
    return c


def flechas():
    """Una moto que llega por detras y una mina que espera delante."""
    g = jugando(0, 0x200, velocidad=3)
    P.saca(g, 5, -90, 0)
    P.saca(g, 21, 400, 0)
    c = Camara(g)
    c.vueltas(45, energia=255)
    return c


def fantasma():
    """Sin tocar ninguna tecla: la interrupcion cae en medio de la lectura del mando y la torreta sale sola."""
    g = P.empieza(en_el_menu(), 2)
    P.vuelta(g, 100)
    c = Camara(g)
    c.vueltas(40)
    assert g.mem[P.SUELTA]
    return c


ESCENAS = {
    "menu_redefinir": menu, "empezar": empezar, "correr": correr, "saltos": saltos, "disparos": disparos, "torreta": torreta,
    "mina": lambda: cosa(21, 256, antes=8, tiros=6, cola=8),
    "minas_quietas": lambda: cosa(20, 256, antes=0, d=2, tiros=14, cada=3, cola=4),
    "artillero": lambda: cosa(11, 256, antes=6, d=2, tiros=12, cada=2, cola=6),
    "artillero_suelto": lambda: cosa(13, 256, antes=6, d=2, tiros=12, cada=2, cola=6),
    "artillero_vueltas": lambda: cosa(10, 256, antes=60, cola=10, velocidad=2),
    "speed": lambda: cosa(9, -60, antes=0, d=3, tiros=0, cola=60, velocidad=4),
    "speed_corazon": lambda: cosa(65, -60, antes=0, d=3, tiros=14, cada=2, cola=10, velocidad=4),
    "flip_flip": lambda: cosa(38, 256, antes=8, d=1, tiros=14, cada=2, cola=10),
    "flip_flip_bomba": lambda: cosa(39, 256, antes=60, d=2, tiros=0, cola=10),
    "moto": lambda: cosa(5, -90, antes=60, cola=10, velocidad=3),
    "seguimiento": lambda: cosa(4, -90, antes=60, cola=10, velocidad=3),
    "serpiente": lambda: suelta(24, 230, 22, tiros=44, aguante=1, antes=14),
    "tanque_cohetes": lambda: cosa(70, 200, antes=8, d=1, tiros=22, cada=2, cola=12, velocidad=2),
    "tanque_tr54": lambda: suelta(69, 210, 32, tiros=16),
    "moto_destruida": lambda: suelta(5, -30, 46, d=7, tiros=10, velocidad=3, sobre=x_de((39, 40)), antes=8),
    "basura": lambda: cosa(1, 256, antes=8, tiros=0, cola=40),
    "bomba_agua": lambda: cosa(16, 256, antes=8, tiros=0, cola=40),
    "escombros": lambda: cosa(12, 256, antes=8, tiros=6, cola=20),
    "muro": lambda: suelta(17, 256, 8, tiros=14),
    "monton_tierra": lambda: cosa(7, 256, antes=0, cola=60),
    "via_elevada": lambda: cosa(36, 256, 0, antes=0, cola=90, velocidad=6),
    "via_elevada_suelta": lambda: suelta(36, 256, 56, tiros=0, velocidad=6, antes=70),
    "coger_premios": premios, "coger_depositos": depositos, "flechas": flechas, "muerte": muerte, "sin_combustible": sin_combustible, "partida_perdida": game_over,
    "zona_siguiente": zona_siguiente, "repaso": repaso, "final": final, "torreta_sola": fantasma}

# lo que se ha escrito en la memoria en cada una, ademas de las teclas
_S = "la zona y el punto de salida (0xA928, 0xA929, 0xA92A), la velocidad (0xA945) y la lista de la zona, marcada entera como ya salida"
_E = _S + "; la formacion se pide con la rutina del juego (0xBBE6) y la energia se mantiene en 255"
TOCADO = {"menu_redefinir": "nada", "empezar": "nada", "torreta_sola": "la zona de salida; ninguna tecla", "correr": _S, "saltos": _S, "disparos": _S + "; la municion (0xA940)",
          "torreta": _S + "; diez granadas", "serpiente": _E + "; el aguante de cada trozo, a 1", "coger_premios": _E.split(";")[0] + "; los premios se piden a la altura de la torreta, y la energia a 60",
          "coger_depositos": _S + "; 6 de combustible y 10 balas", "flechas": _E, "muerte": _S + "; la energia a 8", "sin_combustible": _S + "; el combustible a 21 y luego a 1",
          "partida_perdida": _S + "; la energia a 0 y una vida", "zona_siguiente": "la zona, el punto de salida y la velocidad",
          "repaso": "la zona, el punto de salida, la velocidad y la cuenta de destruidos (0xAAA1)", "final": "la zona, el punto de salida y la velocidad"}
TOCADO.update({n: _E for n in ESCENAS if n not in TOCADO})


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(d, exist_ok=True)
    for n in sys.argv[2:] or ESCENAS:
        ESCENAS[n]().guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main()
