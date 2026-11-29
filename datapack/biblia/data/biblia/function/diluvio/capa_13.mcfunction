# Capa 13 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~13 ~-24 ~24 ~13 ~-5 minecraft:water
fill ~-24 ~13 ~5 ~24 ~13 ~24 minecraft:water
fill ~-24 ~13 ~-4 ~-16 ~13 ~4 minecraft:water
fill ~16 ~13 ~-4 ~24 ~13 ~4 minecraft:water
# El arca sube de 11 a 12
clone ~-15 ~11 ~-4 ~15 ~19 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~12 ~-4
fill ~-15 ~11 ~-4 ~15 ~11 ~4 minecraft:water
execute positioned ~-15 ~11 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
