# Abre una mision nueva: reinicia tareas y muestra el marcador lateral. Macro: titulo.
scoreboard players reset * biblia_lista
$scoreboard objectives modify biblia_lista displayname {"text":"$(titulo)","color":"gold"}
scoreboard objectives setdisplay sidebar biblia_lista
scoreboard players set #t1 biblia_mision 0
scoreboard players set #t2 biblia_mision 0
scoreboard players set #t3 biblia_mision 0
scoreboard players set #suma biblia_mision 0
