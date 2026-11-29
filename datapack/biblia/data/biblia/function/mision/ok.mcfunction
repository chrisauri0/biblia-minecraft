# Marca una tarea como cumplida: puntuacion, marcador en verde, quita su texto flotante y suena. Macro: i, texto.
$scoreboard players set #t$(i) biblia_mision 1
$scoreboard players display name #l$(i) biblia_lista {"text":"[X] $(texto)","color":"green"}
$kill @e[tag=biblia_rotulo_t$(i)]
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.8 1.3
