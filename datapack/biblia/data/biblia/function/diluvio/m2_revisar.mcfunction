# Revisa la mision 2. Interior del arca: desde (-14,1,-3) con dx=28 dy=5 dz=5.
execute positioned ~-14 ~1 ~-3 store result score #n biblia_mision if entity @e[tag=biblia_animal,dx=28,dy=5,dz=5]
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 0 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 0/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 1 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 1/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 2 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 2/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 3 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 3/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 4 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 4/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 5 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Animales en el arca 5/6","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 6.. run function biblia:mision/ok {i:1,texto:"Animales en el arca 6/6"}
execute if score #t2 biblia_mision matches 0 positioned ~-14 ~1 ~-3 if entity @a[dx=28,dy=5,dz=5] run function biblia:mision/ok {i:2,texto:"Entrar al arca"}
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
scoreboard players operation #suma biblia_mision += #t2 biblia_mision
execute if score #suma biblia_mision matches 0 run function biblia:mision/titulo {titulo:"Al arca 0/2"}
execute if score #suma biblia_mision matches 1 run function biblia:mision/titulo {titulo:"Al arca 1/2"}
