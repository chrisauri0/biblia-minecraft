# Mision 3: salir del arca y edificar el altar (Genesis 8:18-20). Contexto: diluvio/en.
function biblia:mision/mostrar {titulo:"Salir del arca 0/2"}
function biblia:mision/linea {i:1,orden:2,texto:"Salir del arca"}
function biblia:mision/linea {i:2,orden:1,texto:"Fogata en el altar"}
kill @e[tag=biblia_rotulo_mision]
summon minecraft:text_display ~0.5 ~16.6 ~5.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Sal del arca"}
summon minecraft:text_display ~6.5 ~15.3 ~6.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t2"],billboard:"center",text:"Pon una fogata aqui"}
give @a[scores={biblia_cap=6}] minecraft:campfire
tellraw @a[scores={biblia_cap=6}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Sal del arca por la puerta.","color":"gray"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Coloca la fogata que te damos sobre el altar de piedra.","color":"gray"}
