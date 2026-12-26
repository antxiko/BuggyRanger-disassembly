#!/usr/bin/env python3
"""Los once efectos que pide el juego, ejecutando sus rutinas: 0xB5D8 lo pide y 0xB527, una vez por cuadro, prepara y escribe los catorce registros.

No hay musica. La lista de 0xB1FD trae 30 efectos; los otros 19 no los pide ninguna instruccion. Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

CORTO = 0.6                                                      # los mas cortos llevan silencio detras
# numero: (fichero, que es)
SONIDOS = {0x01: ("son_total", "el total del repaso, el rotulo de la fase y cada tecla redefinida"), 0x02: ("son_parcial", "cada punto del repaso"),
           0x03: ("son_premio", "coger un premio o un deposito"), 0x06: ("son_enemigo_tira", "un enemigo dispara o suelta una bomba"),
           0x08: ("son_golpe", "el coche choca con un obstaculo"), 0x0A: ("son_bala", "un tiro de la torreta"), 0x15: ("son_explosion", "algo destruido"),
           0x16: ("son_salto", "el coche salta"), 0x1B: ("son_granada", "una granada"), 0x1C: ("son_suelta", "la torreta sale del coche"),
           0x1D: ("son_acopla", "la torreta se acopla")}


def pasos(n):
    """Los cuadros que dura el efecto n."""
    return F.b(F.w(0xB1FD + 2 * n)) & 0x7F


def pedidos():
    """Los numeros que piden las instrucciones: ld a,n delante de call 0xEA93 y de ld (0xA942),a."""
    r = set()
    for a in range(0xAD26, 0xEAAD - 5):
        if F.b(a) == 0x3E and (F.b(a + 2), F.w(a + 3)) in ((0xCD, 0xEA93), (0x32, 0xA942)):
            r.add(F.b(a + 1))
    return r


def graba(g, menu, n):
    """[(registro, valor)] de cada cuadro."""
    import partida as P
    g.vuelve(menu)
    P.empieza(g)
    g.z.iff = 0
    g.mem[0xB667:0xB677] = bytes([0xFF]) * 16
    g.llama(0xB5D8, a=n)
    g.al_psg()
    r = []
    for _ in range(pasos(n) + 2):
        g.llama(0xB527)
        r.append([(k, v) for _t, k, v in g.al_psg() if k < 14])
    return r


def main(d):
    import numpy as np
    from maquina import Maquina
    from psg_sintesis import MUESTREO, a_mp3, sintetiza
    os.makedirs(d, exist_ok=True)
    g = Maquina().menu()
    m = g.guarda()
    assert pedidos() == set(SONIDOS), sorted(pedidos())
    for n, (f, que) in SONIDOS.items():
        w = sintetiza(graba(g, m, n), 50).astype(float)
        oye = np.nonzero(np.abs(w) > 300)[0]
        w = np.concatenate([w, np.zeros(max(int(CORTO * MUESTREO) - len(w), MUESTREO // 10))]).astype(np.int16)
        r = os.path.join(d, f + ".mp3")
        a_mp3(w, r)
        print("%-18s 0x%02X en 0x%04X  %3d cuadros, se oye %.2f s, %5d bytes: %s" % (
            f, n, F.w(0xB1FD + 2 * n), pasos(n), (oye[-1] - oye[0]) / MUESTREO if len(oye) else 0, os.path.getsize(r), que))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
