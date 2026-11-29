execute if score #t1 biblia_mision matches 0 if items block ~-6 ~0 ~6 container.* minecraft:brick run function biblia:mision/ok {i:1,texto:"Ladrillos al obrador"}
execute if score #t2 biblia_mision matches 0 if block ~0 ~0 ~4 minecraft:bricks run function biblia:mision/ok {i:2,texto:"Bloque de ladrillos"}
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
execute if score #suma biblia_mision matches 1.. if score #etapa biblia_mision matches 0 run function biblia:babel/nivel1
execute if score #suma biblia_mision matches 1.. if score #etapa biblia_mision matches 0 run scoreboard players set #etapa biblia_mision 1
execute if score #suma biblia_mision matches 2.. if score #etapa biblia_mision matches 1 run function biblia:babel/nivel2
execute if score #suma biblia_mision matches 2.. if score #etapa biblia_mision matches 1 run scoreboard players set #etapa biblia_mision 2
execute if score #suma biblia_mision matches 0 run function biblia:mision/titulo {titulo:"Hagamos ladrillo 0/2"}
execute if score #suma biblia_mision matches 1 run function biblia:mision/titulo {titulo:"Hagamos ladrillo 1/2"}
