# Mision de las ofrendas: reinicia las tareas, da los objetos y muestra la barra. Se ejecuta como el servidor.
scoreboard players set #t1 biblia_mision 0
scoreboard players set #t2 biblia_mision 0
scoreboard players set #t3 biblia_mision 0
scoreboard players set #suma biblia_mision 0
give @a[scores={biblia_cap=4}] minecraft:flint_and_steel
give @a[scores={biblia_cap=4}] minecraft:lead
bossbar set biblia:mision name {"text":"Ofrendas: oveja en el altar de Abel, su fogata encendida y trigo en el barril de Cain","color":"yellow"}
bossbar set biblia:mision color yellow
bossbar set biblia:mision style progress
bossbar set biblia:mision max 3
bossbar set biblia:mision value 0
bossbar set biblia:mision visible true
bossbar set biblia:mision players @a[scores={biblia_cap=4}]
tellraw @a[scores={biblia_cap=4}] {"text":"Pista: abre la puerta del corral, ata una oveja con la rienda y llevala al altar de Abel (a tu derecha).","color":"gray"}
tellraw @a[scores={biblia_cap=4}] {"text":"Pista: enciende la fogata del altar de Abel con el yesquero.","color":"gray"}
tellraw @a[scores={biblia_cap=4}] {"text":"Pista: cosecha trigo en el campo de Cain y dejalo en el barril de su altar (a tu izquierda).","color":"gray"}
