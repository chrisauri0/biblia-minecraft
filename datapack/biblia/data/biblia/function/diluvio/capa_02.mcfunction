# Capa 2 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~2 ~-24 ~24 ~2 ~-5 minecraft:water
fill ~-24 ~2 ~5 ~24 ~2 ~24 minecraft:water
fill ~-24 ~2 ~-4 ~-16 ~2 ~4 minecraft:water
fill ~16 ~2 ~-4 ~24 ~2 ~4 minecraft:water
# El arca sube de 0 a 1
clone ~-15 ~0 ~-4 ~15 ~8 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~1 ~-4
fill ~-15 ~0 ~-4 ~15 ~0 ~4 minecraft:water
execute positioned ~-15 ~0 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
