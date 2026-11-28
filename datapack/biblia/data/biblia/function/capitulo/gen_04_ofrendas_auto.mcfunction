# Salida de emergencia: tras 3 minutos el narrador completa las tareas pendientes.
function biblia:tierra/en {f:"m_auto"}
tellraw @a[scores={biblia_cap=4}] {"text":"(El narrador completa lo que faltaba.)","color":"gray"}
