# Salida de emergencia: el narrador completa lo que falte. Posicion = centro de la Tierra de Nod.
execute if score #t1 biblia_mision matches 0 run tp @e[type=minecraft:sheep,distance=..30,limit=1,sort=random] ~3 ~ ~-3
execute if score #t2 biblia_mision matches 0 run setblock ~3 ~1 ~-1 minecraft:campfire[lit=true]
execute if score #t3 biblia_mision matches 0 run item replace block ~-3 ~1 ~-1 container.0 with minecraft:wheat 5
