#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - "0f1a texto" comenta la instruccion de esa direccion.
  - lo que queda sin comentar y llama a una rutina lleva lo que hace esa rutina; lo que lee o escribe una variable, su nombre (src/variables.txt); lo
    que va con IX, el campo de la ficha de esa parte del programa.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"ranuras": 0x9000, "traslado": 0xDAC0, "portada1": 0x8800, "portada2": 0x8800, "juego": 0x5EEC}
# las dos pantallas llevan el mismo programa: las notas se escriben una vez
MISMO = {"portada2": "portada1"}
FICHA = {0: "su figura; 0, hueco libre", 1: "su x, byte bajo", 2: "su x, byte alto", 3: "su altura", 4: "los cuadros que le quedan a este paso", 5: "su guion, byte bajo",
         6: "su guion, byte alto"}
COSA = {**FICHA, 7: "1: se pinta delante del coche", 8: "el guion de cuando la destruyen", 9: "su aguante, o que premio es", 0x0A: "el dano que hace",
        0x0B: "su primera conducta", 0x0C: "su segunda conducta", 0x0D: "la formacion con que salio"}
PASO = {0: "los cuadros que dura el paso", 1: "la figura", 2: "lo que avanza", 3: "lo que sube"}
HOJA = {0: "la figura; 0, lleva una lista", 1: "su x", 2: "y byte alto", 3: "su altura", 4: "su texto", 5: "los puntos de cada uno", 6: "y byte alto"}
LISTA = {0: "la figura; 0, el final", 1: "", 2: ""}
SUENA = {0: "el numero del efecto; 0xFF, hueco libre", 1: "por que paso va"}
CAJA = {0: "x de su caja", 1: "la altura de su caja", 2: "el ancho", 3: "el alto"}
IX = [(0xB136, 0xB1C5, HOJA), (0xB1C5, 0xB1D9, LISTA), (0xB54D, 0xB5D8, SUENA), (0xB981, 0xB9B2, FICHA), (0xBABF, 0xBBA8, FICHA), (0xBBE6, 0xBCEB, COSA),
      (0xBD80, 0xBEB7, FICHA), (0xBEB7, 0xBFF3, FICHA), (0xC00A, 0xC020, CAJA), (0xC0BC, 0xC11A, FICHA), (0xC1BC, 0xC1F1, FICHA), (0xC251, 0xC5F6, COSA)]
IY = [(0xBBE6, 0xBC3F, {0: "el guion; bit 7, hay mas", 1: "su x", 2: "su altura"}), (0xBC94, 0xBCEB, {0: "la figura; bit 7, delante", 1: "las dos conductas",
      2: "el aguante y el dano", 3: "el guion de cuando la destruyen"}), (0xBED7, 0xBF36, PASO), (0xC11A, 0xC186, {0: "su figura"}),
      (0xC186, 0xC1BC, {0: "la altura de abajo del segundo", 1: "la izquierda del segundo", 2: "y byte alto", 3: "la altura de arriba del segundo", 4: "la derecha del segundo",
                        5: "y byte alto", 6: "la altura de abajo del primero", 7: "la izquierda del primero", 8: "y byte alto", 9: "la altura de arriba del primero",
                        0x0A: "la derecha del primero", 0x0B: "y byte alto"}),
      (0xC1CC, 0xC1F1, {0: "la altura de abajo", 1: "la izquierda", 2: "y byte alto", 3: "la altura de arriba", 4: "la derecha", 5: "y byte alto"})]
FALLOS = []


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    p = os.path.join(S, n + ".mano")
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                FALLOS.append("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
                continue
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                FALLOS.append("%s: no es el principio de una instruccion: %s" % (nombre, ln))
                continue
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def corta(t):
    """La primera frase de lo que hace una rutina, para decirla donde se llama."""
    t = re.split(r"[.:;(]", t)[0].strip()
    return (t[0].lower() + t[1:] if t[1:2].islower() else t) if t else ""


def automatico(m, mod, hechos, va, rutinas, propias):
    out = []
    n16 = lambda a: mod.b(a, 1) | mod.b(a, 2) << 8
    for i, a in enumerate(mod.ins):
        if a in hechos:
            continue
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        sig = mod.ins[i + 1] if i + 1 < len(mod.ins) else a
        v = mod.oper(a)
        salto = op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4)
        relativo = sig + mod.t._s8(op2) if op in (0x18, 0x20, 0x28, 0x30, 0x38) else None
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if op == 0xCD:
            c = rutinas.get(v)
        elif op == 0xC3 and v in propias:
            c = rutinas.get(v)
        elif relativo is not None and relativo in propias and not (a - 0x60 < relativo <= a):
            c = rutinas.get(relativo)
        elif op == 0xD3 and op2 in (0x98, 0x99, 0xA0, 0xA1, 0xAA):
            c = {0x98: "a la VRAM", 0x99: "la direccion de la VRAM", 0xA0: "el registro del PSG", 0xA1: "su valor", 0xAA: "la fila del teclado"}[op2]
        elif op == 0xDB and op2 in (0x98, 0xA2, 0xA9):
            c = {0x98: "lee de la VRAM", 0xA2: "lo que tiene", 0xA9: "sus teclas: 0, pulsada"}[op2]
        elif op in (0xDD, 0xFD) and n >= 3 and op2 not in (0x21, 0x22, 0x2A):
            t = next((t for x, y, t in (IX if op == 0xDD else IY) if x <= a < y), None)
            c = t.get(mod.b(a, 2)) if t and m == "juego" else None
        elif v is not None and not salto and v in va:
            c = ("guarda " if guarda else "") + va[v]
        elif op == 0xED and op2 == 0xB0:
            bc = next((n16(k) for k in reversed(mod.ins[max(0, i - 4):i]) if mod.b(k) == 0x01), None)
            c = "copia %d bytes" % bc if bc else None
        if c:
            out.append("C 0x%04x %s" % (a, c))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m in ORG:
        mod = Modulo(m)
        L = reparte(lee(MISMO.get(m, m)) + (lee(m) if m in MISMO else []), mod, m)
        hechos = {int(x.split()[1], 16) for x in L if x[0] == "C"}
        rut = {int(x.split()[1], 16): corta(x.split(" ", 3)[3]) for x in L if x[0] == "L" and len(x.split(" ", 3)) > 3}
        L += automatico(m, mod, hechos, va if m == "juego" else {}, rut, rut)
        L += etiquetas(mod, L)
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
            no = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in no:
                            print("--", no[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
        elif not rep:
            with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")
    if FALLOS:
        raise SystemExit("\n".join(FALLOS))


if __name__ == "__main__":
    main()
