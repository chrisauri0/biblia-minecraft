# Salida de emergencia de la mision 1.
execute if score #t1 biblia_mision matches 0 run item replace block ~-6 ~0 ~8 container.0 with minecraft:oak_log 8
execute if score #t2 biblia_mision matches 0 run item replace block ~1 ~1 ~3 container.0 with minecraft:wheat 8
execute if score #t3 biblia_mision matches 0 run setblock ~0 ~1 ~4 minecraft:oak_door[half=lower,facing=south]
execute if score #t3 biblia_mision matches 0 run setblock ~0 ~2 ~4 minecraft:oak_door[half=upper,facing=south]
