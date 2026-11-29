# Mision 1: construir el arca. Se ejecuta como el servidor, en el contexto de diluvio/en.
function biblia:mision/mostrar {titulo:"Construir el arca 0/3"}
scoreboard players set #etapa biblia_mision 0
function biblia:mision/linea {i:1,orden:3,texto:"Traer madera al taller"}
function biblia:mision/linea {i:2,orden:2,texto:"Guardar comida en el arca"}
function biblia:mision/linea {i:3,orden:1,texto:"Poner la puerta"}
kill @e[tag=biblia_rotulo_mision]
summon minecraft:text_display ~-5.5 ~2.2 ~8.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Trae madera aqui"}
summon minecraft:text_display ~1.5 ~2.6 ~3.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t2"],billboard:"center",text:"Guarda comida aqui"}
summon minecraft:text_display ~0.5 ~3.4 ~5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t3"],billboard:"center",text:"Pon la puerta aqui"}
give @a[scores={biblia_cap=6}] minecraft:iron_axe
give @a[scores={biblia_cap=6}] minecraft:oak_door
tellraw @a[scores={biblia_cap=6}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Tala arboles y deja troncos en el barril del taller (junto a la mesa de trabajo).","color":"gray"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Cosecha trigo del campo y guardalo en el barril dentro del arca.","color":"gray"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Coloca la puerta que te damos en la entrada del arca.","color":"gray"}
