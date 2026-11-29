scoreboard players set #t1 biblia_mision 1
scoreboard players display name #l1 biblia_lista {"text":"[X] Llevar oveja al altar","color":"green"}
kill @e[tag=biblia_rotulo_t1]
execute as @a[scores={biblia_cap=4}] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
