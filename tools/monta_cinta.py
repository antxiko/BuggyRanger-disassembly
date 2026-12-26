#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan y al cargador en BASIC (src/cargador.bas)
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

Fichero de la cinta   carga          listado    donde se ejecuta o se usa
  slots               0x9000-0x9100  ranuras    donde carga
  rel                 0xDAC0-0xDB1B  traslado   donde carga; 26 bytes los copia a 0xF975 y siguen alli
  scr1                0x8800-0xA401  portada1   donde carga
  scr1 (el segundo)   0x8800-0xA401  portada2   donde carga
  buggy0              0x8800-0xD21A  juego      en 0x5EEC-0xA905, menos el ultimo byte (0xE1), que no se copia
  buggy1              0x8800-0xC9A7  juego      en 0xA906-0xEAAC, menos el ultimo byte (0x12), que no se copia
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "a355f8a1648544dc7ed1e874242f61ac5899c1afade659d43ae37f13f02069a9"
CARGA = 0x8800
PRIMERO = 0x4A1A                   # lo que se copia de buggy0; lo demas del juego es de buggy1
SOBRA = (0xE1, 0x12)               # el byte que cada uno lleva detras
FICHEROS = (("07_slots", 0x9000, 0x9000), ("09_rel", 0xDAC0, 0xDAC0), ("11_scr1", CARGA, CARGA), ("13_scr1", CARGA, CARGA),
            ("15_buggy0", CARGA, 0xDAC0), ("17_buggy1", CARGA, 0xDAD2))


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def bloques():
    """Los bloques de la cinta, tal como los lee la BIOS: cabeceras y ficheros."""
    return [lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 18)]


def prepara():
    c = []
    for n, a, r in FICHEROS:
        d = lee(W, "cinta", n + ".bin")
        assert struct.unpack("<HHH", d[:6]) == (a, a + len(d) - 7, r), n
        c.append(d[6:])
    sal = {"ranuras": c[0], "traslado": c[1], "portada1": c[2], "portada2": c[3], "juego": c[4][:-1] + c[5][:-1]}
    assert len(c[4]) == PRIMERO + 1 and (c[4][-1], c[5][-1]) == SOBRA
    for m, b in sal.items():
        with open(os.path.join(W, m + ".raw"), "wb") as s:
            s.write(b)
    with open(os.path.join(RAIZ, "src", "cargador.bas"), "wb") as s:
        s.write(lee(W, "cinta", "05_buggy.ascii"))
    with open(os.path.join(W, "cinta", "manifest.json"), encoding="utf-8") as f:
        man = json.load(f)
    for x in man["blocks"]:
        x.pop("data", None)
    with open(os.path.join(RAIZ, "src", "cinta.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(man, f, indent=1, ensure_ascii=False)
        f.write("\n")


def monta(d):
    def m(x):
        return lee(d, x + ".bin")

    j = m("juego")
    cuerpos = [m("ranuras"), m("traslado"), m("portada1"), m("portada2"), j[:PRIMERO] + bytes(SOBRA[:1]), j[PRIMERO:] + bytes(SOBRA[1:])]
    datos = [b"\xEA" * 10 + b"buggy ", lee(RAIZ, "src", "cargador.bas")]
    for (n, a, r), c in zip(FICHEROS, cuerpos):
        datos += [b"\xD0" * 10 + n[3:].ljust(6).encode(), struct.pack("<HHH", a, a + len(c) - 1, r) + c]
    man = json.loads(lee(RAIZ, "src", "cinta.json").decode("utf-8"))
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for x in man["blocks"]:
        head = bytes.fromhex(x["head"])
        out.append(x["id"])
        if x["id"] == 0x4B:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
