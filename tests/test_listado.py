"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import sonidos  # noqa: E402

ORG = {"ranuras": 0x9000, "traslado": 0xDAC0, "portada1": 0x8800, "portada2": 0x8800, "juego": 0x5EEC}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los cinco trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in ORG:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(F.crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)

    def test_el_cargador(self):
        b = lee("src", "cargador.bas")
        self.assertIn("CLEAR10,&H87FF", b)
        self.assertEqual(b.count('BLOAD"cas:"'), 3)

    def test_las_dos_pantallas_llevan_el_mismo_programa(self):
        self.assertEqual(F.crudo("portada1")[:0x100 - 4], F.crudo("portada2")[:0x100 - 4])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            hecho = bytearray(len(F.crudo(m)))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        n = c = 0
        for m in ORG:
            for ln in lee("src", m + ".asm").splitlines():
                k = re.match(r"^\t.*;[0-9a-f]{4}(.*)$", ln)
                if k:
                    n, c = n + 1, c + (";" in k.group(1))
        self.assertGreater(n, 3900)
        self.assertGreater(c / n, 0.45)

    def test_rutinas_con_nombre(self):
        """Todo lo que se llama con call tiene nombre propio."""
        for m in ORG:
            malas = [x for x in re.findall(r"\tcall (L_[0-9A-F]{4})", lee("src", m + ".asm"))]
            self.assertEqual(malas, [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; BUGGY RANGER - MSX \(Dinamic\) - ")


class Tablas(unittest.TestCase):
    def test_dibujos_sin_huecos(self):
        """Los 72 del fondo llenan 0x5EEC-0x6D6B y las 99 figuras, 0x6D6C-0x9F65."""
        for tabla, n, base, fin, k in ((0xD0ED, F.N_FONDO, F.FONDO, 0x6D6C, 1), (0xCF61, F.N_FIGURAS, F.FIGURAS, 0x9F66, 2)):
            p = base
            for i in range(n):
                a = tabla + 4 * i
                self.assertEqual(base + F.w(a), p)
                p += k * F.b(a + 2) * F.b(a + 3)
            self.assertEqual(p, fin)

    def test_registros(self):
        """Lo que miden las tablas de registros cuadra con donde empieza la siguiente."""
        for a, n, fin in ((0xD629, 81, 0xD76F), (0xD76F, 29, 0xD8CD), (0xE186, 8, 0xE1A8), (0xE284, 99, 0xE412)):
            self.assertEqual(a + 2 + n * F.w(a), fin)

    def test_las_seis_zonas(self):
        self.assertEqual([len(F.zona(z)[1]) for z in range(6)], [27, 24, 34, 27, 31, 34])
        for z in range(6):
            ult = F.grupo(F.zona(z)[1][-1])
            self.assertEqual(ult, [(67 + z % 2, 0, False)])           # el final de la zona o el de la fase
            self.assertEqual(sum((71, 0, False) in F.grupo(i) for i in F.zona(z)[1]), (2, 1, 2, 1, 1, 0)[z])

    def test_lo_que_no_sale(self):
        g, fo, _gu, cl, fi, bl, _d = F.alcance()
        self.assertEqual([i for i in range(46) if i not in g], [30, 31, 38])
        self.assertEqual(len([i for i in range(72) if i not in fo]), 29)
        self.assertEqual(len([i for i in range(1, 82) if i not in cl]), 22)
        self.assertNotIn(96, fi)
        self.assertNotIn(58, fi)
        self.assertEqual(max(bl), 26)

    def test_clases(self):
        """Aguante, dano y conducta de lo que se cuenta en el informe."""
        for i, fig, aguante, dano, con in ((13, 39, 2, 1, 9), (15, 79, 2, 1, 9), (21, 78, 1, 10, 6), (19, 66, 3, 10, 10), (20, 77, 2, 10, 10), (22, 67, 8, 8, 5),
                                           (26, 68, 6, 3, 3), (75, 30, 6, 4, 10), (79, 38, 6, 12, 10), (1, 35, 2, 5, 4), (16, 37, 2, 5, 4), (2, 36, 15, 15, 4)):
            c = F.clase(i)
            self.assertEqual((c["figura"], c["aguante"], c["dano"], c["conducta1"]), (fig, aguante, dano, con))
        self.assertEqual(F.clase(2)["muerte"], 0)                     # los escombros no se rompen
        self.assertEqual(F.guion(F.clase(70)["muerte"])[0][0][1] & 0x7F, 38)    # el corazon

    def test_avisos(self):
        """De los avisos del salpicadero solo se piden el 7, el 0x0C y el 0x0D; el 0x20 es el final."""
        r = [F.b(a - 1) for a in range(0xAD26, 0xE94A) if F.b(a) == 0xCD and F.w(a + 1) == 0xC05D and F.b(a - 2) == 0x3E]
        self.assertEqual(sorted(r), [0x07, 0x0C, 0x0D, 0x20])

    def test_efectos(self):
        self.assertEqual(sonidos.pedidos(), set(sonidos.SONIDOS))
        self.assertEqual((0xB239 - 0xB1FD) // 2, 30)

    def test_textos(self):
        self.assertEqual(F.texto(0xACCA)[1][2], "(C) DINAMIC - IRON BYTE 1990")
        self.assertEqual(F.D[0xA90E - F.ORG:0xA921 - F.ORG], b"PRUEBA DE IMPRESION")


class Entrega(unittest.TestCase):
    def test_nombres_sin_repetir(self):
        n = [os.path.splitext(os.path.basename(f))[0] for f in glob.glob(os.path.join(RAIZ, "work", "web", "*", "*.*"))]
        self.assertGreater(len(n), 80)
        self.assertEqual(len(n), len(set(n)))

    def test_el_informe_nombra_lo_que_hay(self):
        t = lee("work", "INFORME-WEB.md")
        for f in glob.glob(os.path.join(RAIZ, "work", "web", "*", "*.*")):
            n = os.path.splitext(os.path.basename(f))[0]
            self.assertIn(re.sub(r"(_en)?(_peq)?$", "", n), t)

    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("west ?bank|manhattan|hardest|westbank|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
