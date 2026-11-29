# Capa 9 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~9 ~-24 ~24 ~9 ~-5 minecraft:water
fill ~-24 ~9 ~5 ~24 ~9 ~24 minecraft:water
fill ~-24 ~9 ~-4 ~-16 ~9 ~4 minecraft:water
fill ~16 ~9 ~-4 ~24 ~9 ~4 minecraft:water
# El arca sube de 7 a 8
clone ~-15 ~7 ~-4 ~15 ~15 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~8 ~-4
fill ~-15 ~7 ~-4 ~15 ~7 ~4 minecraft:water
execute positioned ~-15 ~7 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
