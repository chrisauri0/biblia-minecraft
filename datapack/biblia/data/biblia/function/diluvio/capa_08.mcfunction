# Capa 8 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~8 ~-24 ~24 ~8 ~-5 minecraft:water
fill ~-24 ~8 ~5 ~24 ~8 ~24 minecraft:water
fill ~-24 ~8 ~-4 ~-16 ~8 ~4 minecraft:water
fill ~16 ~8 ~-4 ~24 ~8 ~4 minecraft:water
# El arca sube de 6 a 7
clone ~-15 ~6 ~-4 ~15 ~14 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~7 ~-4
fill ~-15 ~6 ~-4 ~15 ~6 ~4 minecraft:water
execute positioned ~-15 ~6 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
