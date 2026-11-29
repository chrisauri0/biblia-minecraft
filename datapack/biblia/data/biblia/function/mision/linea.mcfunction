# Agrega una tarea pendiente al marcador. Macro: i (1..3), orden (mayor = mas arriba), texto (corto).
$scoreboard players set #l$(i) biblia_lista $(orden)
$scoreboard players display name #l$(i) biblia_lista {"text":"[ ] $(texto)","color":"gray"}
