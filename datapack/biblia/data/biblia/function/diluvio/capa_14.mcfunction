# Capa 14 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~14 ~-24 ~24 ~14 ~-5 minecraft:water
fill ~-24 ~14 ~5 ~24 ~14 ~24 minecraft:water
fill ~-24 ~14 ~-4 ~-16 ~14 ~4 minecraft:water
fill ~16 ~14 ~-4 ~24 ~14 ~4 minecraft:water
# El arca sube de 12 a 13
clone ~-15 ~12 ~-4 ~15 ~20 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~13 ~-4
fill ~-15 ~12 ~-4 ~15 ~12 ~4 minecraft:water
execute positioned ~-15 ~12 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
