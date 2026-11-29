scoreboard players set #t3 biblia_mision 1
scoreboard players display name #l3 biblia_lista {"text":"[X] Dejar trigo en barril","color":"green"}
kill @e[tag=biblia_rotulo_t3]
execute as @a[scores={biblia_cap=4}] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
