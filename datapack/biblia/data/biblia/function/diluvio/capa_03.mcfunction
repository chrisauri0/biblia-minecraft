# Capa 3 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~3 ~-24 ~24 ~3 ~-5 minecraft:water
fill ~-24 ~3 ~5 ~24 ~3 ~24 minecraft:water
fill ~-24 ~3 ~-4 ~-16 ~3 ~4 minecraft:water
fill ~16 ~3 ~-4 ~24 ~3 ~4 minecraft:water
# El arca sube de 1 a 2
clone ~-15 ~1 ~-4 ~15 ~9 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~2 ~-4
fill ~-15 ~1 ~-4 ~15 ~1 ~4 minecraft:water
execute positioned ~-15 ~1 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
