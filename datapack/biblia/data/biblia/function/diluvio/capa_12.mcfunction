# Capa 12 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~12 ~-24 ~24 ~12 ~-5 minecraft:water
fill ~-24 ~12 ~5 ~24 ~12 ~24 minecraft:water
fill ~-24 ~12 ~-4 ~-16 ~12 ~4 minecraft:water
fill ~16 ~12 ~-4 ~24 ~12 ~4 minecraft:water
# El arca sube de 10 a 11
clone ~-15 ~10 ~-4 ~15 ~18 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~11 ~-4
fill ~-15 ~10 ~-4 ~15 ~10 ~4 minecraft:water
execute positioned ~-15 ~10 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
