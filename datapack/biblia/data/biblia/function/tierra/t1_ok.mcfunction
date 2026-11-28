scoreboard players set #t1 biblia_mision 1
tellraw @a[scores={biblia_cap=4}] {"text":"Tarea cumplida: la oveja esta en el altar de Abel.","color":"green"}
execute as @a[scores={biblia_cap=4}] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
