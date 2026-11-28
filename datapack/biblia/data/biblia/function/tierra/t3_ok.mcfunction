scoreboard players set #t3 biblia_mision 1
tellraw @a[scores={biblia_cap=4}] {"text":"Tarea cumplida: el trigo de Cain esta en su altar.","color":"green"}
execute as @a[scores={biblia_cap=4}] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
