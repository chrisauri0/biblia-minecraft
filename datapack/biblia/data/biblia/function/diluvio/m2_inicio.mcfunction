# Mision 2: los animales entran al arca (Genesis 7:1-9). Contexto: diluvio/en.
function biblia:mision/mostrar {titulo:"Al arca 0/2"}
function biblia:mision/linea {i:1,orden:2,texto:"Animales en el arca 0/6"}
function biblia:mision/linea {i:2,orden:1,texto:"Entrar al arca"}
kill @e[tag=biblia_rotulo_mision]
summon minecraft:text_display ~0.5 ~3.6 ~5.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Trae los animales aqui"}
summon minecraft:text_display ~0.5 ~4.3 ~5.5 {Tags:["biblia_diluvio","biblia_rotulo_mision","biblia_rotulo_t2"],billboard:"center",text:"Entra al arca"}
# La familia de Noe entra al arca
tp @e[tag=biblia_f1] ~-6 ~1 ~-1
tp @e[tag=biblia_f2] ~-5 ~1 ~-1
tp @e[tag=biblia_f3] ~-4 ~1 ~-1
tp @e[tag=biblia_f4] ~-3 ~1 ~-1
tp @e[tag=biblia_f5] ~-2 ~1 ~-1
# Parejas de animales
summon minecraft:cow ~-2 ~0 ~20 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:cow ~2 ~0 ~20 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:sheep ~-6 ~0 ~21 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:sheep ~6 ~0 ~21 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:pig ~-3 ~0 ~22 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:pig ~3 ~0 ~22 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:chicken ~0 ~0 ~18 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:chicken ~1 ~0 ~18 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:horse ~-8 ~0 ~17 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:horse ~8 ~0 ~18 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:rabbit ~-1 ~0 ~22 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:rabbit ~1 ~0 ~22 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:goat ~-5 ~0 ~18 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
summon minecraft:goat ~5 ~0 ~18 {Tags:["biblia_diluvio","biblia_animal"],PersistenceRequired:1b}
give @a[scores={biblia_cap=6}] minecraft:lead 2
give @a[scores={biblia_cap=6}] minecraft:wheat 16
give @a[scores={biblia_cap=6}] minecraft:carrot 16
give @a[scores={biblia_cap=6}] minecraft:wheat_seeds 16
tellraw @a[scores={biblia_cap=6}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Guia al menos 6 animales al interior del arca. Atraelos con trigo, zanahorias o semillas, o llevalos con riendas.","color":"gray"}
tellraw @a[scores={biblia_cap=6}] {"text":"- Entra tu tambien al arca.","color":"gray"}
