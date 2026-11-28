# Revisa las tres tareas (cada 20 ticks). Posicion = centro de la Tierra de Nod.
execute if score #t1 biblia_mision matches 0 positioned ~3 ~ ~-2 if entity @e[type=minecraft:sheep,distance=..3] run function biblia:tierra/t1_ok
execute if score #t2 biblia_mision matches 0 if block ~3 ~1 ~-1 minecraft:campfire[lit=true] run function biblia:tierra/t2_ok
execute if score #t3 biblia_mision matches 0 if items block ~-3 ~1 ~-1 container.* minecraft:wheat run function biblia:tierra/t3_ok
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
scoreboard players operation #suma biblia_mision += #t3 biblia_mision
execute store result bossbar biblia:mision value run scoreboard players get #suma biblia_mision
