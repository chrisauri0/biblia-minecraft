# Capa 7 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~7 ~-24 ~24 ~7 ~-5 minecraft:water
fill ~-24 ~7 ~5 ~24 ~7 ~24 minecraft:water
fill ~-24 ~7 ~-4 ~-16 ~7 ~4 minecraft:water
fill ~16 ~7 ~-4 ~24 ~7 ~4 minecraft:water
# El arca sube de 5 a 6
clone ~-15 ~5 ~-4 ~15 ~13 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~6 ~-4
fill ~-15 ~5 ~-4 ~15 ~5 ~4 minecraft:water
execute positioned ~-15 ~5 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
