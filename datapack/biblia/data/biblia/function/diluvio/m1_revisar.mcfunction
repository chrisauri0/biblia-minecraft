# Revisa la mision 1 y levanta el arca por etapas segun el progreso.
execute if score #t1 biblia_mision matches 0 if items block ~-6 ~0 ~8 container.* #minecraft:logs run function biblia:mision/ok {i:1,texto:"Traer madera al taller"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:wheat run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:bread run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:apple run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:carrot run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:potato run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t2 biblia_mision matches 0 if items block ~1 ~1 ~3 container.* minecraft:hay_block run function biblia:mision/ok {i:2,texto:"Guardar comida en el arca"}
execute if score #t3 biblia_mision matches 0 if block ~0 ~1 ~4 #minecraft:doors run function biblia:mision/ok {i:3,texto:"Poner la puerta"}
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
scoreboard players operation #suma biblia_mision += #t3 biblia_mision
execute if score #suma biblia_mision matches 1.. if score #etapa biblia_mision matches 0 run function biblia:diluvio/etapa1
execute if score #suma biblia_mision matches 2.. if score #etapa biblia_mision matches 1 run function biblia:diluvio/etapa2
execute if score #suma biblia_mision matches 0 run function biblia:mision/titulo {titulo:"Construir el arca 0/3"}
execute if score #suma biblia_mision matches 1 run function biblia:mision/titulo {titulo:"Construir el arca 1/3"}
execute if score #suma biblia_mision matches 2 run function biblia:mision/titulo {titulo:"Construir el arca 2/3"}
