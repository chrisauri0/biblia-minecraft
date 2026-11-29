# Capa 4 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~4 ~-24 ~24 ~4 ~-5 minecraft:water
fill ~-24 ~4 ~5 ~24 ~4 ~24 minecraft:water
fill ~-24 ~4 ~-4 ~-16 ~4 ~4 minecraft:water
fill ~16 ~4 ~-4 ~24 ~4 ~4 minecraft:water
# El arca sube de 2 a 3
clone ~-15 ~2 ~-4 ~15 ~10 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~3 ~-4
fill ~-15 ~2 ~-4 ~15 ~2 ~4 minecraft:water
execute positioned ~-15 ~2 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
