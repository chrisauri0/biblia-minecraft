# Capa 5 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~5 ~-24 ~24 ~5 ~-5 minecraft:water
fill ~-24 ~5 ~5 ~24 ~5 ~24 minecraft:water
fill ~-24 ~5 ~-4 ~-16 ~5 ~4 minecraft:water
fill ~16 ~5 ~-4 ~24 ~5 ~4 minecraft:water
# El arca sube de 3 a 4
clone ~-15 ~3 ~-4 ~15 ~11 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~4 ~-4
fill ~-15 ~3 ~-4 ~15 ~3 ~4 minecraft:water
execute positioned ~-15 ~3 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
