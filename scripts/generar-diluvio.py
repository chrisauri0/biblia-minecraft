#!/usr/bin/env python3
"""Genera las partes repetitivas del diluvio (Genesis 7-9):
capas de agua que suben (y levantan el arca), capas que bajan, y el arcoiris.
Coordenadas relativas al centro de la zona (biblia:diluvio/en). Uso: python3 -I scripts/generar-diluvio.py"""
import math, pathlib
D = pathlib.Path(__file__).resolve().parent.parent / "datapack/biblia/data/biblia/function/diluvio"
CAPAS = 15        # capas de agua 0..14
FLOTA = 2         # a partir de esta capa el arca sube una por capa
BUFFER = 150      # altura relativa donde se copia el arca al subirla
# Arca: x -15..15, z -4..4, y a..a+8 (a = altura del fondo)
def rects(y, bloque, modo=""):
    m = f" {modo}" if modo else ""
    return [f"fill ~-24 ~{y} ~-24 ~24 ~{y} ~-5 {bloque}{m}",
            f"fill ~-24 ~{y} ~5 ~24 ~{y} ~24 {bloque}{m}",
            f"fill ~-24 ~{y} ~-4 ~-16 ~{y} ~4 {bloque}{m}",
            f"fill ~16 ~{y} ~-4 ~24 ~{y} ~4 {bloque}{m}"]
disp_sube, disp_baja = ["# Despacha la capa actual (#capa). Generado."], ["# Despacha la capa que baja (#capa). Generado."]
for k in range(CAPAS):
    L = [f"# Capa {k} del diluvio (generado por scripts/generar-diluvio.py)"]
    L += rects(k, "minecraft:water")
    if k >= FLOTA:
        a = k - FLOTA
        L += [f"# El arca sube de {a} a {a+1}",
              f"clone ~-15 ~{a} ~-4 ~15 ~{a+8} ~4 ~-15 ~{BUFFER} ~-4",
              f"clone ~-15 ~{BUFFER} ~-4 ~15 ~{BUFFER+8} ~4 ~-15 ~{a+1} ~-4",
              f"fill ~-15 ~{a} ~-4 ~15 ~{a} ~4 minecraft:water",
              f"execute positioned ~-15 ~{a} ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~"]
    L.append("playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8")
    (D / f"capa_{k:02d}.mcfunction").write_text("\n".join(L) + "\n")
    disp_sube.append(f"execute if score #capa biblia_mision matches {k} run function biblia:diluvio/capa_{k:02d}")
    B = [f"# Baja la capa {k} (generado)"] + rects(k, "minecraft:air", "replace minecraft:water")
    (D / f"baja_{k:02d}.mcfunction").write_text("\n".join(B) + "\n")
    disp_baja.append(f"execute if score #capa biblia_mision matches {k} run function biblia:diluvio/baja_{k:02d}")
(D / "capa.mcfunction").write_text("\n".join(disp_sube) + "\n")
(D / "baja.mcfunction").write_text("\n".join(disp_baja) + "\n")
ALTO_FINAL = CAPAS - 1 - FLOTA + 1
print("altura final del fondo del arca:", ALTO_FINAL)

# Arcoiris: semicirculo de vidrio de colores en el plano z=-22, centro y=+14
colores = ["red", "orange", "yellow", "lime", "light_blue", "blue", "purple"]
L = ["# Arcoiris del pacto (Genesis 9:13). Generado por scripts/generar-diluvio.py"]
for i, c in enumerate(colores):
    r = 24 - i
    puntos = set()
    for x in range(-r - 1, r + 2):
        for y in range(0, r + 2):
            d = math.hypot(x, y)
            if r - 0.5 <= d < r + 0.5:
                puntos.add((x, y))
    for x, y in sorted(puntos):
        L.append(f"setblock ~{x} ~{14+y} ~-22 minecraft:{c}_stained_glass")
(D / "arcoiris.mcfunction").write_text("\n".join(L) + "\n")
print("arcoiris:", len(L) - 1, "bloques")
