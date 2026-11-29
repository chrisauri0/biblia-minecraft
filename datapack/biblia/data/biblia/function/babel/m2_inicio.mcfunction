# Mision 2: escuchar a los constructores, que ya no se entienden (Genesis 11:5-7). Contexto: babel/en.
function biblia:mision/mostrar {titulo:"La confusion 0/1"}
scoreboard players set #b1 biblia_mision 0
scoreboard players set #b2 biblia_mision 0
scoreboard players set #b3 biblia_mision 0
scoreboard players set #b4 biblia_mision 0
function biblia:mision/linea {i:1,orden:1,texto:"Escuchar constructores 0/4"}
kill @e[tag=biblia_rotulo_mision]
summon minecraft:text_display ~0.5 ~3 ~4.5 {Tags:["biblia_babel","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Escucha a los constructores"}
tellraw @a[scores={biblia_cap=7}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=7}] {"text":"- Acercate a cada uno de los 4 constructores, alrededor de la torre, para escuchar lo que dicen.","color":"gray"}
