# Mision de las ofrendas: reinicia tareas, da objetos y muestra el marcador lateral. Se ejecuta como el servidor, en el contexto de tierra/en.
scoreboard players set #t1 biblia_mision 0
scoreboard players set #t2 biblia_mision 0
scoreboard players set #t3 biblia_mision 0
scoreboard players set #suma biblia_mision 0
give @a[scores={biblia_cap=4}] minecraft:flint_and_steel
give @a[scores={biblia_cap=4}] minecraft:lead

# Marcador lateral: una linea por tarea (el orden lo da la puntuacion)
scoreboard players reset * biblia_lista
scoreboard objectives modify biblia_lista displayname {"text":"Ofrendas 0/3","color":"gold"}
scoreboard players set #l1 biblia_lista 3
scoreboard players set #l2 biblia_lista 2
scoreboard players set #l3 biblia_lista 1
scoreboard players display name #l1 biblia_lista {"text":"[ ] Llevar oveja al altar","color":"gray"}
scoreboard players display name #l2 biblia_lista {"text":"[ ] Encender fogata","color":"gray"}
scoreboard players display name #l3 biblia_lista {"text":"[ ] Dejar trigo en barril","color":"gray"}
scoreboard objectives setdisplay sidebar biblia_lista

function biblia:tierra/rotulos
# Chat: solo las instrucciones iniciales (el relato llega 7 segundos despues, en gen_04_ofrendas_relato)
tellraw @a[scores={biblia_cap=4}] {"text":"Instrucciones de la mision:","color":"gold"}
tellraw @a[scores={biblia_cap=4}] {"text":"- Abre la puerta del corral, ata una oveja con la rienda y llevala al altar de Abel (a tu derecha).","color":"gray"}
tellraw @a[scores={biblia_cap=4}] {"text":"- Enciende la fogata del altar de Abel con el yesquero.","color":"gray"}
tellraw @a[scores={biblia_cap=4}] {"text":"- Cosecha trigo en el campo de Cain y dejalo en el barril de su altar (a tu izquierda).","color":"gray"}
