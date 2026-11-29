# Capa 10 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~10 ~-24 ~24 ~10 ~-5 minecraft:water
fill ~-24 ~10 ~5 ~24 ~10 ~24 minecraft:water
fill ~-24 ~10 ~-4 ~-16 ~10 ~4 minecraft:water
fill ~16 ~10 ~-4 ~24 ~10 ~4 minecraft:water
# El arca sube de 8 a 9
clone ~-15 ~8 ~-4 ~15 ~16 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~9 ~-4
fill ~-15 ~8 ~-4 ~15 ~8 ~4 minecraft:water
execute positioned ~-15 ~8 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
