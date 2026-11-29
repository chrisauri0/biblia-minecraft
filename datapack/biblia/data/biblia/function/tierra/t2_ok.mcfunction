scoreboard players set #t2 biblia_mision 1
scoreboard players display name #l2 biblia_lista {"text":"[X] Encender fogata","color":"green"}
kill @e[tag=biblia_rotulo_t2]
execute as @a[scores={biblia_cap=4}] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
