# Capa 11 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~11 ~-24 ~24 ~11 ~-5 minecraft:water
fill ~-24 ~11 ~5 ~24 ~11 ~24 minecraft:water
fill ~-24 ~11 ~-4 ~-16 ~11 ~4 minecraft:water
fill ~16 ~11 ~-4 ~24 ~11 ~4 minecraft:water
# El arca sube de 9 a 10
clone ~-15 ~9 ~-4 ~15 ~17 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~10 ~-4
fill ~-15 ~9 ~-4 ~15 ~9 ~4 minecraft:water
execute positioned ~-15 ~9 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
