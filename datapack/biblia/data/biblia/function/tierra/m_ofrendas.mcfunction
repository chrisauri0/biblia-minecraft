execute if score #t1 biblia_mision matches 0 positioned ~3 ~ ~-2 if entity @e[type=minecraft:sheep,distance=..3] run function biblia:tierra/t1_ok
execute if score #t2 biblia_mision matches 0 if block ~3 ~1 ~-1 minecraft:campfire[lit=true] run function biblia:tierra/t2_ok
execute if score #t3 biblia_mision matches 0 if items block ~-3 ~1 ~-1 container.* minecraft:wheat run function biblia:tierra/t3_ok
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
scoreboard players operation #suma biblia_mision += #t3 biblia_mision

# Titulo del marcador con el progreso
execute if score #suma biblia_mision matches 0 run scoreboard objectives modify biblia_lista displayname {"text":"Ofrendas 0/3","color":"gold"}
execute if score #suma biblia_mision matches 1 run scoreboard objectives modify biblia_lista displayname {"text":"Ofrendas 1/3","color":"gold"}
execute if score #suma biblia_mision matches 2 run scoreboard objectives modify biblia_lista displayname {"text":"Ofrendas 2/3","color":"gold"}
