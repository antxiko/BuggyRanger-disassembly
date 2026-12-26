#!/usr/bin/env python3
"""Las imagenes, dibujadas desde los ficheros de la cinta con tools/pintor.py. Uso: imagenes.py carpeta

Cada una va a su tamano; las grandes llevan al lado una reducida (_peq). Las que tienen rotulos salen tambien en ingles (_en).
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import pintor as Q  # noqa: E402

# figura: (clase de cosa, castellano, ingles). Clase: e, enemigo; o, obstaculo; p, premio; d, deposito; a, adorno
NOMBRE = {
    35: ("o", "basura (TRASHCAN)", "TRASHCAN"), 36: ("o", "escombros", "rubble"), 37: ("o", "BOMBA DE AGUA", "WATER PUMP"),
    46: ("o", "MURO DE CONTENCION", "RETAINING WALL"), 64: ("o", "montón de tierra", "mound"), 65: ("o", "montón pequeño", "small mound"),
    39: ("e", "moto", "motorbike"), 40: ("e", "moto, en caballito", "motorbike, wheelie"), 79: ("e", "SISTEMA DE SEGUIMIENTO", "TRACKING SYSTEM"),
    78: ("e", "MINA", "MINE"), 66: ("e", "ARTILLERO FLOTANTE", "FLOATING GUNNER"), 77: ("e", "SPEED, caza-bombardero", "SPEED, fighter-bomber"),
    54: ("e", "FLIP-FLIP", "FLIP-FLIP"), 67: ("e", "SERPIENTE MULTIAPILER, cabeza", "SERPENT, head"), 68: ("e", "SERPIENTE, cuerpo", "SERPENT, body"),
    38: ("e", "SUPER-TANQUE lanzacohetes", "SUPER TANK, rockets"), 30: ("e", "SUPER-TANQUE TR54", "SUPER TANK TR54"),
    47: ("d", "barril: 15 de combustible", "barrel: 15 fuel"), 49: ("d", "bidón: 45 de combustible", "can: 45 fuel"), 48: ("d", "misiles: 64 balas", "missiles: 64 bullets"),
    52: ("p", "bolas: el doble de daño", "balls: double damage"), 53: ("p", "vuelta a las balas", "back to bullets"), 60: ("p", "10 granadas", "10 grenades"),
    61: ("p", "energía: 127", "energy: 127"), 62: ("p", "EXTRA: 50.000 puntos", "EXTRA: 50,000 points"), 63: ("p", "una vida", "extra life")}
COLOR = {"e": (200, 0, 0), "o": (200, 100, 0), "p": (0, 140, 0), "d": (0, 90, 210), "a": (120, 120, 120)}
LEYENDA = {"es": (("e", "enemigos"), ("o", "obstáculos"), ("p", "premios"), ("d", "depósitos"), ("a", "adornos")),
           "en": (("e", "enemies"), ("o", "obstacles"), ("p", "prizes"), ("d", "supplies"), ("a", "scenery"))}
CLASE = {f: n[0] for f, n in NOMBRE.items()}
CLASE.update({55: "e", 56: "e", 57: "e", 59: "e", 41: "e", 13: "e"})
PIE = 26


def letra(t):
    """Una letra con acentos; si no esta, la de PIL."""
    for f in ("C:/Windows/Fonts/arial.ttf", "DejaVuSans.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"):
        try:
            return ImageFont.truetype(f, t)
        except OSError:
            pass
    return ImageFont.load_default(size=t)


def guarda(im, d, n, peq=0):
    r = os.path.join(d, n + ".png")
    im.save(r, optimize=True)
    if peq:
        im.convert("RGB").resize((im.width // peq, im.height // peq), Image.BOX).save(os.path.join(d, n + "_peq.png"), optimize=True)
    print("%-26s %4d x %4d" % (n, im.width, im.height))


def dos(im, k=2):
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


def figura_rgb(i, color=(0, 0, 0)):
    t, m = Q.fig(i)
    a = np.zeros(t.shape + (4,), np.uint8)
    a[...] = (255, 255, 255, 255)
    a[t == 1] = color + (255,)
    a[(m == 1) & (t == 0)] = (0, 0, 0, 0)
    return Image.fromarray(a)


def primera(g):
    """La clase en que se convierte un guion al empezar, siguiendo los saltos."""
    while g is not None:
        pasos, sig = F.guion(g)
        for _n, f, _x, _y, _c in pasos:
            if f & 0x80:
                return F.clase(f & 0x7F)
        g = sig
    return None


def cosas_zona(z):
    """[(figura, x en la zona, altura, delante)] de todo lo que sale, y las x de los puntos de salida y del final."""
    r, salidas, fin = [], [], []
    for t, i in enumerate(F.zona(z)[1]):
        for fo, x, detras in F.grupo(i):
            for g, gx, y in F.formacion(fo):
                c = primera(g)
                X = 256 * (t - 1 if detras else t + 1) + x + gx
                if c["conducta2"] == 27:
                    salidas.append(X)
                elif c["conducta2"] in (25, 26):
                    fin.append(X)
                else:
                    r.append((c["figura"], X, y, c["delante"]))
    return r, salidas, fin


def mapa(z, len_):
    cosas, salidas, fin = cosas_zona(z)
    n = len(F.zona(z)[1]) + 1
    n = (n + 3) // 4 * 4
    bloques = F.zona(z)[0]
    l = np.zeros((88, 256 * n + 256), np.uint8)
    for k in range(min(n, len(bloques), fin[0] // 256 + 1)):
        Q.pon_bloque(l, bloques[k], 256 * k)
    a = np.full((88, 256 * n, 3), 255, np.uint8)
    a[l[:, :256 * n] == 1] = (150, 150, 150)
    tira = Image.fromarray(a).convert("RGBA")
    for f, x, y, _d in sorted(cosas, key=lambda c: c[3]):
        i = figura_rgb(f, COLOR[CLASE.get(f, "a")])
        tira.alpha_composite(i, (max(x, 0), max(88 - y - i.height, 0)))
    dr = ImageDraw.Draw(tira)
    marcas = [(0, {"es": "SALIDA", "en": "START"}[len_])] + [(x, {"es": "PUNTO DE SALIDA", "en": "CHECKPOINT"}[len_]) for x in salidas] + \
             [(x, {"es": "FINAL", "en": "END"}[len_]) for x in fin]
    for x, _t in marcas:
        dr.line((x, 0, x, 87), fill=(170, 0, 170), width=2)
    im = Image.new("RGB", (1024, 40 + (88 + PIE) * (n // 4)), (255, 255, 255))
    dr = ImageDraw.Draw(im)
    x = 6
    dr.text((x, 6), {"es": "FASE %d, ZONA %d", "en": "PHASE %d, ZONE %d"}[len_] % (z // 2 + 1, z % 2 + 1), font=letra(24), fill=(0, 0, 0))
    x = 300
    for c, t in LEYENDA[len_]:
        dr.rectangle((x, 12, x + 16, 28), fill=COLOR[c])
        dr.text((x + 22, 6), t, font=letra(22), fill=(0, 0, 0))
        x += 34 + int(dr.textlength(t, font=letra(22)))
    for k in range(n // 4):
        y = 40 + (88 + PIE) * k
        im.paste(tira.crop((1024 * k, 0, 1024 * k + 1024, 88)).convert("RGB"), (0, y))
        dr.rectangle((0, y + 88, 1023, y + 88 + PIE - 1), fill=(225, 225, 225))
        dr.text((4, y + 88), "%d" % (4 * k), font=letra(20), fill=(90, 90, 90))
        for x, t in marcas:
            if 1024 * k <= x < 1024 * k + 1024:
                w = int(dr.textlength(t, font=letra(20)))
                dr.text((min(max(x - 1024 * k - w // 2, 40), 1020 - w), y + 88), t, font=letra(20), fill=(170, 0, 170))
    return im


def hoja_figuras(lista, titulos, ancho=760, k=2):
    """Una lista de figuras con su nombre debajo."""
    im = Image.new("RGB", (ancho, 3000), (150, 175, 205))
    dr = ImageDraw.Draw(im)
    x = y = 8
    alto = 0
    for f, t in zip(lista, titulos):
        if isinstance(f, int):
            f = [(f, 0, 0)]
        ims = [(figura_rgb(i), a, b_) for i, a, b_ in f]
        w = max(a + i.width for i, a, _b in ims) * k
        h = max(b_ + i.height for i, _a, b_ in ims) * k
        tw = int(dr.textlength(t, font=letra(15)))
        c = max(w, tw) + 18
        if x + c > ancho:
            x, y, alto = 8, y + alto + 34, 0
        for i, a, b_ in ims:
            g = i.resize((i.width * k, i.height * k), Image.NEAREST)
            im.paste(g, (x + a * k, y + h - b_ * k - g.height), g)
        dr.text((x, y + h + 4), t, font=letra(15), fill=(0, 0, 0))
        x, alto = x + c, max(alto, h)
    return im.crop((0, 0, ancho, y + alto + 34))


def lista_hoja(n):
    """Las figuras de una hoja del repaso, puestas en su sitio."""
    p, r = F.w(0xAB27 + 7 * n + 1), []
    while F.b(p):
        r.append((F.b(p), F.w(p + 1), F.b(p + 3)))
        p += 4
    x, y = min(a for _f, a, _b in r), min(c for _f, _a, c in r)
    return [(f, a - x, c - y) for f, a, c in r]


def en_ventana(l, negro=False, **k):
    return pantalla.a_imagen(Q.salpicadero(ventana_=l, tinta=15 if negro else 1, papel=1 if negro else 15, **k))


def texto_ventana(*listas):
    l = np.zeros((88, 256), np.uint8)
    for t in listas:
        Q.escribe(l, t)
    return l


def coche(l, x=40, y=0, torreta=1, postura=1, ruedas=12):
    """El coche como lo coloca la postura 1 (0xBE22): detras la torreta, luego la carroceria y las ruedas."""
    p = 0xD76F + 2 + 12 * (postura - 1)
    r = [(F.b(p + 3 * k + 1), F.b(p + 3 * k + 2)) for k in range(4)]
    for f, (a, b_) in ((torreta, r[3]), (10, r[2]), (ruedas, r[0]), (ruedas, r[1])):
        Q.pon_figura(l, f, x + a, y + b_)


def main(d):
    os.makedirs(d, exist_ok=True)
    G = lambda im, n, peq=0: guarda(im, d, n, peq)
    G(dos(pantalla.a_imagen(Q.pantalla_carga(1))), "carga")
    G(dos(pantalla.a_imagen(Q.pantalla_carga(2))), "salpicadero")
    G(dos(en_ventana(texto_ventana(F.texto(0xEA3F)), True)), "menu")
    rot = lambda a, c: [(f, x, t + c) for f, x, t in F.texto(a)]
    G(dos(en_ventana(texto_ventana(rot(0xAC9C, "1"), rot(0xAC92, "1"), rot(0xACB2, "3")), True)), "rotulo_fase")
    G(dos(en_ventana(texto_ventana(F.texto(0xACCA)), True)), "game_over")
    G(dos(en_ventana(texto_ventana(F.texto(F.mensaje(0x20))), True)), "mision_cumplida")
    l = Q.ventana(1, 0x780)
    coche(l)
    G(dos(en_ventana(l)), "partida")
    for z in range(6):
        for n in ("es", "en"):
            G(mapa(z, n), "mapa_fase%d_zona%d%s" % (z // 2 + 1, z % 2 + 1, "" if n == "es" else "_en"), 2)
    # las once hojas
    im = Image.new("RGB", (3 * 246 - 6, 4 * 94 - 6), (60, 60, 60))
    for k in range(11):
        i = np.where(Q.hoja(k)[:, 8:248] == 1, 0, 255).astype(np.uint8)
        im.paste(Image.fromarray(i).convert("RGB"), (246 * (k % 3), 94 * (k // 3)))
    G(dos(im), "repaso_hojas", 2)
    # las figuras, por clases
    orden = [78, 66, 77, lista_hoja(6), 39, 40, 79, 67, 68, lista_hoja(9), lista_hoja(8)]
    ids = [78, 66, 77, 54, 39, 40, 79, 67, 68, 38, 30]
    otros = [35, 37, 46, 36, 64, 65]
    premios = [52, 53, 60, 61, 62, 63, 49, 47, 48]
    for k, s in ((1, ""), (2, "_en")):
        G(hoja_figuras(orden, [NOMBRE[i][k] for i in ids]), "enemigos" + s)
        G(hoja_figuras(otros, [NOMBRE[i][k] for i in otros]), "obstaculos" + s)
        G(hoja_figuras(premios, [NOMBRE[i][k] for i in premios]), "premios" + s)
    todas = [i for i in range(1, 100) if F.figura(i)[0] > 1]
    G(hoja_figuras(todas, [str(i) for i in todas], 900), "figuras_todas")
    # el coche con las cinco direcciones de la torreta, y las ocho de la torreta suelta con su bala
    im = Image.new("RGB", (5 * 100, 64), (255, 255, 255))
    for k in range(5):
        l = np.zeros((64, 256), np.uint8)
        coche(l, 16, 0, k + 1)
        im.paste(Image.fromarray(np.where(l[:, :100] == 1, 0, 255).astype(np.uint8)).convert("RGB"), (100 * k, 0))
    G(dos(im), "coche_direcciones")
    G(hoja_figuras(list(range(1, 9)) + list(range(15, 23)), [str(i) for i in range(1, 9)] * 2, 560, 3), "torreta_y_balas")
    # el fondo: los 26 bloques y los dibujos sueltos
    im = Image.new("RGB", (4 * 262, 7 * 110), (150, 175, 205))
    dr = ImageDraw.Draw(im)
    for n in range(1, 27):
        l = np.zeros((88, 256), np.uint8)
        Q.pon_bloque(l, n, 0)
        x, y = 262 * ((n - 1) % 4), 110 * ((n - 1) // 4)
        im.paste(Image.fromarray(np.where(l == 1, 0, 255).astype(np.uint8)).convert("RGB"), (x, y + 18))
        dr.text((x + 2, y), str(n), font=letra(15), fill=(0, 0, 0))
    G(im, "fondo_bloques", 2)
    im = Image.new("RGB", (900, 700), (150, 175, 205))
    dr = ImageDraw.Draw(im)
    x = y = 6
    alto = 0
    for n in range(1, F.N_FONDO + 1):
        t = Q.fondo(n)
        if t.shape[0] == 1:
            continue
        w = max(t.shape[1] * 2, 18) + 10
        if x + w > 900:
            x, y, alto = 6, y + alto + 26, 0
        im.paste(dos(Image.fromarray(np.where(t == 1, 0, 255).astype(np.uint8))).convert("RGB"), (x, y + 16))
        dr.text((x, y), str(n), font=letra(13), fill=(0, 0, 0))
        x, alto = x + w, max(alto, t.shape[0] * 2)
    G(im.crop((0, 0, 900, y + alto + 26)), "fondo_dibujos")
    # las letras: las de la ventana y las de los avisos
    l = np.zeros((88, 256), np.uint8)
    Q.escribe(l, [(k // 24, 0, "".join(chr(32 + j) for j in range(k, min(k + 24, 59)))) for k in range(0, 59, 24)])
    G(dos(Image.fromarray(np.where(l[:24, :192] == 1, 255, 0).astype(np.uint8)), 3), "letras_ventana")
    a = np.zeros((14, 27 * 8), np.uint8)
    for k in range(27):
        a[:, 8 * k:8 * k + 8] = Q.bits([[F.b(0xAD66 + 14 * k + y)] for y in range(14)])
    G(dos(Image.fromarray(a * 255), 3), "letras_avisos")
    # el salpicadero: la municion, los depositos y las flechas
    im = Image.new("P", (256, 3 * 98))
    im.putpalette(pantalla._P)
    for k, (m, e, b_, c, f) in enumerate(((0, 255, 127, 63, (2, 2)), (1, 131, 64, 33, (2, 7)), (0, 17, 9, 3, (7, 2)))):
        im.paste(pantalla.a_imagen(Q.salpicadero(m, e, b_, c, None, flechas=f)[98:192]), (0, 98 * k))
    G(dos(im), "salpicadero_estados")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
