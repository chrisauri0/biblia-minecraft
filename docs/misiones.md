# Motor de misiones (compartido)

Una mision = una pausa en la narracion hasta que se cumplen tareas. Compartida: cualquier jugador del capitulo avanza todas las tareas.

Piezas (ejemplo: Genesis 4, ofrendas):
- `capitulo/gen_04_ofrendas`: arranca la mision (construye lo necesario, reinicia tareas, da objetos, muestra la barra, programa la revision y la salida de emergencia).
- `tierra/m_inicio`: tareas en 0, objetos y barra (`bossbar biblia:mision`).
- `tierra/m_ofrendas`: revisa cada tarea con comandos de deteccion (`if entity`, `if block`, `if items block`). Cada tarea cumplida llama a `tN_ok`.
- `capitulo/gen_04_ofrendas_check`: se repite cada 20 ticks; al llegar #suma al total llama a `..._listo`, que sigue la narracion.
- `capitulo/gen_04_ofrendas_auto` + `tierra/m_auto`: a los 3 minutos el narrador completa lo pendiente (nadie se atora).
- Las tareas guardan su estado en el marcador `biblia_mision` (#t1, #t2, #t3, #suma).
- `cancelar_todo` apaga la barra y las revisiones programadas.

Para una mision nueva: copiar ese patron, cambiando tareas, textos y tiempos.
