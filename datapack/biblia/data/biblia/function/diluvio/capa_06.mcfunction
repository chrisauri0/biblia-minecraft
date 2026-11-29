# Capa 6 del diluvio (generado por scripts/generar-diluvio.py)
fill ~-24 ~6 ~-24 ~24 ~6 ~-5 minecraft:water
fill ~-24 ~6 ~5 ~24 ~6 ~24 minecraft:water
fill ~-24 ~6 ~-4 ~-16 ~6 ~4 minecraft:water
fill ~16 ~6 ~-4 ~24 ~6 ~4 minecraft:water
# El arca sube de 4 a 5
clone ~-15 ~4 ~-4 ~15 ~12 ~4 ~-15 ~150 ~-4
clone ~-15 ~150 ~-4 ~15 ~158 ~4 ~-15 ~5 ~-4
fill ~-15 ~4 ~-4 ~15 ~4 ~4 minecraft:water
execute positioned ~-15 ~4 ~-4 as @e[dx=30,dy=9,dz=8] at @s run tp @s ~ ~1 ~
playsound minecraft:weather.rain master @a ~ ~10 ~ 3 0.8
