execute if score #b1 biblia_mision matches 0 as @e[tag=biblia_b1] at @s if entity @a[distance=..3] run function biblia:babel/hablar {i:1,palabra:"Mayim!"}
execute if score #b2 biblia_mision matches 0 as @e[tag=biblia_b2] at @s if entity @a[distance=..3] run function biblia:babel/hablar {i:2,palabra:"Hydor!"}
execute if score #b3 biblia_mision matches 0 as @e[tag=biblia_b3] at @s if entity @a[distance=..3] run function biblia:babel/hablar {i:3,palabra:"Aqua!"}
execute if score #b4 biblia_mision matches 0 as @e[tag=biblia_b4] at @s if entity @a[distance=..3] run function biblia:babel/hablar {i:4,palabra:"Ma!"}
scoreboard players operation #n biblia_mision = #b1 biblia_mision
scoreboard players operation #n biblia_mision += #b2 biblia_mision
scoreboard players operation #n biblia_mision += #b3 biblia_mision
scoreboard players operation #n biblia_mision += #b4 biblia_mision
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 0 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Escuchar constructores 0/4","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 1 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Escuchar constructores 1/4","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 2 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Escuchar constructores 2/4","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 3 run scoreboard players display name #l1 biblia_lista {"text":"[ ] Escuchar constructores 3/4","color":"gray"}
execute if score #t1 biblia_mision matches 0 if score #n biblia_mision matches 4.. run function biblia:mision/ok {i:1,texto:"Escuchar constructores 4/4"}
scoreboard players operation #suma biblia_mision = #t1 biblia_mision
