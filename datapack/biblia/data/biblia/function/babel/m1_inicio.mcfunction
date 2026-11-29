# Mision 1: hacer ladrillos y poner el primero en la torre (Genesis 11:3-4). Contexto: babel/en.
function biblia:mision/mostrar {titulo:"Hagamos ladrillo 0/2"}
scoreboard players set #etapa biblia_mision 0
function biblia:mision/linea {i:1,orden:2,texto:"Ladrillos al obrador"}
function biblia:mision/linea {i:2,orden:1,texto:"Bloque de ladrillos"}
kill @e[tag=biblia_rotulo_mision]
function biblia:babel/cimiento
summon minecraft:text_display ~-5.5 ~1.8 ~6.5 {Tags:["biblia_babel","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Deja ladrillos aqui"}
summon minecraft:text_display ~0.5 ~1.6 ~4.5 {Tags:["biblia_babel","biblia_rotulo_mision","biblia_rotulo_t2"],billboard:"center",text:"Pon el bloque de ladrillos aqui"}
summon minecraft:villager ~-13 ~0 ~0 {Tags:["biblia_babel","biblia_b1"],CustomName:"Constructor",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~13 ~0 ~0 {Tags:["biblia_babel","biblia_b2"],CustomName:"Constructor",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~-13 ~0 ~-14 {Tags:["biblia_babel","biblia_b3"],CustomName:"Constructor",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~13 ~0 ~-14 {Tags:["biblia_babel","biblia_b4"],CustomName:"Constructor",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
give @a[scores={biblia_cap=7}] minecraft:clay_ball 8
give @a[scores={biblia_cap=7}] minecraft:coal 2
tellraw @a[scores={biblia_cap=7}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=7}] {"text":"- Cuece en el horno las bolas de arcilla que te damos (con el carbon) para hacer ladrillos.","color":"gray"}
tellraw @a[scores={biblia_cap=7}] {"text":"- Deja ladrillos en el barril del obrador.","color":"gray"}
tellraw @a[scores={biblia_cap=7}] {"text":"- Con 4 ladrillos fabrica un bloque de ladrillos en la mesa y colocalo en la marca frente a la torre.","color":"gray"}
