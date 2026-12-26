"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados y con lo que dibuja tools/pintor.py. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import secretos as S  # noqa: E402
import sonidos  # noqa: E402
from maquina import INICIO, VUELTA, Maquina  # noqa: E402

G = Maquina()
G.carga()
CARGADO = bytes(G.mem[F.ORG:0xEAAD])
G.hasta_menu()
M = G.guarda()


class Carga(unittest.TestCase):
    def test_la_cinta_entera(self):
        """RUN"CAS:" en el BASIC deja en 0x5EEC-0xEAAC el listado de juego.asm."""
        self.assertEqual(CARGADO, F.D)

    def test_pantallas(self):
        self.assertEqual(coteja.cargas(), [0, 0])
        G.vuelve(M)


class Dibujo(unittest.TestCase):
    def test_menu(self):
        self.assertEqual(coteja.menus(G, M), 0)

    def test_salpicadero(self):
        self.assertEqual(coteja.salpicaderos(G, M), (12, 0))

    def test_hojas(self):
        mal, total, suyo = coteja.hojas(G, M)
        self.assertEqual((mal, total), (0, suyo))

    def test_partidas(self):
        """Mil doscientas ventanas de las seis zonas, a cinco velocidades."""
        self.assertEqual(coteja.partidas(G, M, 200), (1200, 0, 0))


class Reglas(unittest.TestCase):
    def test_combustible(self):
        """63 unidades de 32 vueltas."""
        self.assertEqual(S.deposito(G, M), 63 * 32)

    def test_seguir(self):
        """ESC y CONTINUAR sigue donde estaba."""
        a, b = S.seguir(G, M)
        self.assertEqual(a[1], b[1])
        self.assertLessEqual(b[0] - a[0], 8)

    def test_via_y_muro(self):
        """La via elevada no se pasa con la torreta puesta, y suelta no estorba; el muro no se rompe desde el coche."""
        lejos, dano, _n = S.paso(G, M, 36, False)
        self.assertLess(lejos, 256)
        self.assertGreaterEqual(dano, 30)
        lejos, dano, _n = S.paso(G, M, 36, True)
        self.assertEqual((lejos, dano), (900, 0))
        lejos, _dano, quedan = S.paso(G, M, 17, False, True)
        self.assertLess(lejos, 256)
        self.assertEqual(quedan, 4)

    def test_los_tanques_no_dejan_pasar(self):
        for f in (69, 70):
            for suelta in (False, True):
                self.assertLess(S.paso(G, M, f, suelta, vueltas=400)[0], 256)

    def test_fases(self):
        """Los finales de zona y de fase llevan a la siguiente."""
        for z, r in ((0, (0, 1)), (1, (1, 0)), (2, (1, 1)), (3, (2, 0)), (4, (2, 1))):
            G.vuelve(M)
            P.empieza(G, z, 256 * (len(F.zona(z)[1]) - 1))
            G.mem[P.VELOCIDAD] = 8
            while (G.mem[P.FASE], G.mem[P.ZONA]) != r:
                p = G.hasta_pc(VUELTA, 0xE965)
                if p == 0xE965:
                    G.pulsa("1")
                    G.hasta_pc(0xE972)
                    G.pulsa()
            self.assertEqual((G.mem[P.FASE], G.mem[P.ZONA]), r)


class Fallos(unittest.TestCase):
    def test_mando(self):
        """Arriba en el mando es tambien el disparo 2, y los dos botones son el disparo 1."""
        r = S.mando(G, M)
        self.assertEqual(r, {"arriba": 0b100010, "abajo": 0b000100, "izquierda": 0b010000, "derecha": 0b001000, "boton A": 1, "boton B": 1})

    def test_pulsacion_fantasma(self):
        """Sin tocar nada, la interrupcion cae entre 0xCE8E y 0xCE90 y el mando sale con todo apretado."""
        r = S.fantasma(G, M)
        self.assertEqual(r[:4], (116, 0, 1, 126))

    def test_hojas_cambiadas(self):
        r = S.cuenta(G, M)
        self.assertEqual({f for f, (_t, h, suya) in r.items() if h != suya}, {36, 37, 78, 66, 54, 57, 59})

    def test_puntos(self):
        """No hay vida por puntos, y la cuenta da la vuelta al pasar de 655.350."""
        self.assertEqual(S.vida_nunca(G, M), 0)
        self.assertEqual([x[2] for x in S.puntos(G, M)], [64500, 64000, 64900, 3464, 4464])

    def test_pausa(self):
        """Soltar STOP no reanuda el juego casi nunca; otra tecla, siempre."""
        parado, sigue, n = S.pausa(G, M)
        self.assertGreaterEqual(parado, n - 3)
        self.assertEqual(parado, sigue)

    def test_corazon(self):
        self.assertEqual(S.corazon(G, M)[65], 63)


class Sonido(unittest.TestCase):
    def test_solo_efectos(self):
        """Cada efecto dura los pasos de su lista y calla al acabar."""
        for n in sonidos.SONIDOS:
            r = sonidos.graba(G, M, n)
            ult = dict(r[-1])
            self.assertEqual((ult[9], ult[10]), (0, 0))
            self.assertTrue(any(v for c in r for k, v in c if k in (9, 10)))


if __name__ == "__main__":
    unittest.main()
