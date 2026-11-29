#!/usr/bin/env python3
"""Genera skins base (64x64, formato de skin de jugador) para los personajes y una vista previa.

Son un punto de partida: retocalas en un editor de skins o en Blockbench.
Salida: src/main/resources/assets/biblia/textures/entity/personaje/<nombre>.png
Uso: python3 -I scripts/generar-skins.py [carpeta_para_vista_previa]
"""
import random, sys, pathlib
from PIL import Image

RAIZ = pathlib.Path(__file__).resolve().parent.parent
SALIDA = RAIZ / "src/main/resources/assets/biblia/textures/entity/personaje"

# (x, y) de cada parte en la plantilla de 64x64; caras: top, bottom, right, front, left, back
def caras(x, y, w, h, d):
    """Caras de una caja de ancho w, alto h y profundidad d empezando en (x, y)."""
    return {
        "top": (x + d, y, w, d), "bottom": (x + d + w, y, w, d),
        "right": (x, y + d, d, h), "front": (x + d, y + d, w, h),
        "left": (x + d + w, y + d, d, h), "back": (x + d + w + d, y + d, w, h),
    }
def partes(delgado):
    a = 3 if delgado else 4
    return {
        "cabeza": caras(0, 0, 8, 8, 8),
        "cuerpo": caras(16, 16, 8, 12, 4),
        "brazo_d": caras(40, 16, a, 12, 4),
        "brazo_i": caras(32, 48, a, 12, 4),
        "pierna_d": caras(0, 16, 4, 12, 4),
        "pierna_i": caras(16, 48, 4, 12, 4),
    }

def hexa(c):
    c = c.lstrip("#")
    return tuple(int(c[i:i+2], 16) for i in (0, 2, 4))

def variar(rgb, r, n=7):
    return tuple(max(0, min(255, v + r.randint(-n, n))) for v in rgb) + (255,)

def oscurecer(rgb, f=0.8):
    return tuple(int(v * f) for v in rgb)

def skin(p):
    """p: diccionario con piel, pelo, barba, tunica, cinto, manga, largo_pelo, delgado, falda."""
    r = random.Random(p["nombre"])
    img = Image.new("RGBA", (64, 64), (0, 0, 0, 0))
    px = img.load()
    P = partes(p["delgado"])
    piel, pelo, tunica, cinto = hexa(p["piel"]), hexa(p["pelo"]), hexa(p["tunica"]), hexa(p["cinto"])
    barba = hexa(p["barba"]) if p.get("barba") else None
    sandalia = hexa("#5a3a1e")

    def pintar(rect, color_fn):
        x0, y0, w, h = rect
        for j in range(h):
            for i in range(w):
                c = color_fn(i, j, w, h)
                if c is not None:
                    px[x0 + i, y0 + j] = variar(c, r)

    # --- cabeza ---
    largo = p["largo_pelo"]  # filas de pelo en los lados (de 8)
    cab = P["cabeza"]
    pintar(cab["top"], lambda i, j, w, h: pelo)
    pintar(cab["bottom"], lambda i, j, w, h: barba or piel)
    pintar(cab["back"], lambda i, j, w, h: pelo if j < max(largo, 6) else piel)
    def lado(i, j, w, h, espejo=False):
        k = w - 1 - i if espejo else i   # k = 0 junto a la cara
        if j < 2 or (j < largo and k >= 2) or k >= 6 and j < max(largo, 6):
            return pelo
        if barba and j >= 5 and k <= 4:
            return barba
        return piel
    pintar(cab["right"], lambda i, j, w, h: lado(i, j, w, h, espejo=True))
    pintar(cab["left"], lambda i, j, w, h: lado(i, j, w, h))
    def cara(i, j, w, h):
        if j < 2 or (j == 2 and i in (0, 7)):
            return pelo
        if largo >= 7 and i in (0, 7) and j < 7:
            return pelo
        if j == 4 and i in (1, 6): return (240, 240, 240)
        if j == 4 and i in (2, 5): return hexa(p.get("ojos", "#3b2a1a"))
        if j == 3 and i in (1, 2, 5, 6): return oscurecer(pelo, 0.9)
        if barba and (j >= 6 or (j == 5 and i in (0, 1, 6, 7))):
            if j == 6 and i in (3, 4): return (120, 60, 50)
            return barba
        if j == 5 and i in (3, 4): return oscurecer(piel, 0.88)
        if j == 6 and i in (3, 4): return (150, 80, 70)
        return piel
    pintar(cab["front"], cara)

    # --- cuerpo: tunica con cinto ---
    cu = P["cuerpo"]
    escote = p.get("escote", True)
    def tronco(i, j, w, h, frente=False):
        if j == 7: return cinto
        if frente and escote and j == 0 and 3 <= i <= 4: return piel
        if frente and p.get("banda") and j < 7 and i == 7 - j: return hexa(p["banda"])
        if frente and p.get("detalle") and j in (1, 2, 3, 4, 5, 6) and i == 3: return oscurecer(tunica, 0.85)
        return tunica
    for cara_n in ("right", "left"):
        pintar(cu[cara_n], lambda i, j, w, h: tronco(i, j, w, h))
    espalda_pelo = p.get("pelo_espalda", 0)  # filas de pelo largo sobre la espalda
    pintar(cu["back"], lambda i, j, w, h: pelo if (j < espalda_pelo and 1 <= i <= 6) else tronco(i, j, w, h))
    pintar(cu["front"], lambda i, j, w, h: tronco(i, j, w, h, frente=True))
    pintar(cu["top"], lambda i, j, w, h: tunica)
    pintar(cu["bottom"], lambda i, j, w, h: tunica)

    # --- brazos: manga de la tunica, luego piel ---
    manga = p["manga"]
    for b in ("brazo_d", "brazo_i"):
        for cara_n, rect in P[b].items():
            if cara_n == "top":
                pintar(rect, lambda i, j, w, h: tunica)
            elif cara_n == "bottom":
                pintar(rect, lambda i, j, w, h: piel)
            else:
                pintar(rect, lambda i, j, w, h: tunica if j < manga else piel)

    # --- piernas: falda de la tunica, piel y sandalias ---
    falda = p["falda"]
    for pn in ("pierna_d", "pierna_i"):
        for cara_n, rect in P[pn].items():
            if cara_n == "top":
                pintar(rect, lambda i, j, w, h: tunica)
            elif cara_n == "bottom":
                pintar(rect, lambda i, j, w, h: sandalia)
            else:
                pintar(rect, lambda i, j, w, h: tunica if j < falda else (sandalia if j == 11 else piel))
    return img

def vista_previa(img, delgado, escala=8):
    """Frente y espalda, uno junto al otro (16x32 cada uno)."""
    P = partes(delgado)
    a = 3 if delgado else 4
    W, H = 16, 32
    out = Image.new("RGBA", ((W * 2 + 6) * escala, (H + 2) * escala), (40, 40, 48, 255))
    def pegar(rect, dx, dy, ox):
        x, y, w, h = rect
        parte = img.crop((x, y, x + w, y + h)).resize((w * escala, h * escala), Image.NEAREST)
        out.alpha_composite(parte, ((ox + dx) * escala, (1 + dy) * escala))
    for ox, cara_n in ((1, "front"), (W + 5, "back")):
        # de frente, el brazo derecho del personaje queda a la izquierda de la imagen
        izq, der = ("brazo_d", "brazo_i") if cara_n == "front" else ("brazo_i", "brazo_d")
        pi, pd = ("pierna_d", "pierna_i") if cara_n == "front" else ("pierna_i", "pierna_d")
        pegar(P["cabeza"][cara_n], 4, 0, ox)
        pegar(P["cuerpo"][cara_n], 4, 8, ox)
        pegar(P[izq][cara_n], 4 - a, 8, ox)
        pegar(P[der][cara_n], 12, 8, ox)
        pegar(P[pi][cara_n], 4, 20, ox)
        pegar(P[pd][cara_n], 8, 20, ox)
    return out

PERSONAJES = [
    # Adan: tunica de pieles (Genesis 3:21), pelo y barba castanos
    dict(nombre="adan", delgado=False, piel="#c08a5e", pelo="#4a2e1a", barba="#4a2e1a", tunica="#8a6440",
         cinto="#5a3e24", manga=3, falda=8, largo_pelo=5, detalle=True),
    # Eva: pelo largo oscuro, tunica de pieles clara
    dict(nombre="eva", delgado=True, piel="#c99468", pelo="#2e1c10", tunica="#a37a50", cinto="#6a4a2a",
         manga=4, falda=10, largo_pelo=8, escote=True, pelo_espalda=5),
    # Cain: labrador, tunica verde olivo, pelo negro y barba corta
    dict(nombre="cain", delgado=False, piel="#b07a50", pelo="#1e1612", barba="#1e1612", tunica="#5e6a34",
         cinto="#3a2a18", manga=5, falda=7, largo_pelo=4, ojos="#2a1a10"),
    # Abel: pastor, tunica clara de lana, manto pardo, joven sin barba
    dict(nombre="abel", delgado=False, piel="#c4906a", pelo="#6a4426", tunica="#e2d6bc", cinto="#7a5434",
         manga=4, falda=8, largo_pelo=5, banda="#7a5434"),
    # Querubin: tunica blanca con cinto y banda dorados, pelo dorado
    dict(nombre="querubin", delgado=False, piel="#e6c6a2", pelo="#d8b048", tunica="#f2efe6", cinto="#d4a020",
         manga=7, falda=10, largo_pelo=6, banda="#d4a020", ojos="#3a5aa0"),
]

def serpiente():
    """Textura de 64x32 para SerpienteModel (mismas posiciones que texOffs en el modelo)."""
    r = random.Random("serpiente")
    img = Image.new("RGBA", (64, 32), (0, 0, 0, 0))
    px = img.load()
    verde, claro, vientre = hexa("#3a5a28"), hexa("#6e8c38"), hexa("#d8c88a")
    cajas = [(0, 0, 3, 3, 4), (14, 0, 3, 3, 4), (28, 0, 3, 3, 4), (42, 0, 3, 3, 4),
             (0, 7, 3, 3, 4), (14, 7, 2, 2, 4), (26, 7, 2, 2, 4), (38, 7, 1, 1, 4), (0, 14, 4, 3, 4)]
    for x, y, w, h, d in cajas:
        for nombre, (x0, y0, ww, hh) in caras(x, y, w, h, d).items():
            for j in range(hh):
                for i in range(ww):
                    c = vientre if nombre == "bottom" else (claro if (i + j + x0) % 3 == 0 else verde)
                    px[x0 + i, y0 + j] = variar(c, r, 6)
    # Ojos en el frente de la cabeza (caja 4x3x4 en 0,14: frente en 4,18)
    for i in (0, 3):
        px[4 + i, 18] = (230, 190, 30, 255)
    px[5, 20] = px[6, 20] = (30, 40, 20, 255)
    # Lengua (1x0x2 en 16,14)
    for i in range(6):
        for j in range(2):
            px[16 + i, 14 + j] = (170, 30, 40, 255)
    return img

if __name__ == "__main__":
    SALIDA.mkdir(parents=True, exist_ok=True)
    previa = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else None
    tiras = []
    for p in PERSONAJES:
        img = skin(p)
        img.save(SALIDA / f"{p['nombre']}.png")
        if previa:
            tiras.append(vista_previa(img, p["delgado"]))
        print("skin:", p["nombre"])
    serpiente().save(SALIDA.parent / "serpiente.png")
    print("textura: serpiente")
    if previa:
        ancho = sum(t.width for t in tiras) + 16 * (len(tiras) - 1)
        hoja = Image.new("RGBA", (ancho, tiras[0].height), (30, 30, 36, 255))
        x = 0
        for t in tiras:
            hoja.alpha_composite(t, (x, 0)); x += t.width + 16
        previa.mkdir(parents=True, exist_ok=True)
        hoja.save(previa / "skins-vista-previa.png")
        print("vista previa:", previa / "skins-vista-previa.png")
