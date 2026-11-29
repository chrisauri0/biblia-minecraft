# Se ejecuta cada tick.

# Los jugadores nuevos empiezan en la creacion
execute as @a[tag=!biblia_inicio] at @s run function biblia:inicio

# Salto de capitulo
scoreboard players enable @a biblia_saltar
execute as @a[scores={biblia_saltar=1..}] run function biblia:saltar

# Espada de fuego del querubin (Genesis 3:24)
execute as @e[tag=biblia_guardia] at @s run particle minecraft:flame ^-0.4 ^1.1 ^0.6 0.05 0.3 0.05 0.01 2
