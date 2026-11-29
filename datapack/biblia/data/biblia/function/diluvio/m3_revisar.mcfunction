execute if score #t1 biblia_mision matches 0 positioned ~0 ~13 ~6 if entity @a[distance=..3] run function biblia:mision/ok {i:1,texto:"Salir del arca"}
execute if score #t2 biblia_mision matches 0 if block ~6 ~14 ~6 #minecraft:campfires run function biblia:mision/ok {i:2,texto:"Fogata en el altar"}
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
execute if score #suma biblia_mision matches 0 run function biblia:mision/titulo {titulo:"Salir del arca 0/2"}
execute if score #suma biblia_mision matches 1 run function biblia:mision/titulo {titulo:"Salir del arca 1/2"}
