# Motor de misiones (compartido)

Una mision = una pausa en la narracion hasta que se cumplen tareas. Compartida: cualquier jugador del capitulo avanza todas las tareas.

Piezas (ejemplo: Genesis 4, ofrendas):
- `capitulo/gen_04_ofrendas`: arranca la mision (altares, tareas en 0, objetos, marcador lateral, textos flotantes, instrucciones en el chat). 7 segundos despues `gen_04_ofrendas_relato` da el relato; el chat no se usa durante la mision.
- `tierra/m_inicio`: tareas en 0, objetos y barra (marcador lateral `biblia_lista` + actionbar + textos flotantes).
- `tierra/m_ofrendas`: revisa cada tarea con comandos de deteccion (`if entity`, `if block`, `if items block`). Cada tarea cumplida llama a `tN_ok`.
- `capitulo/gen_04_ofrendas_check`: se repite cada 20 ticks; al llegar #suma al total llama a `..._listo`, que sigue la narracion.
- `capitulo/gen_04_ofrendas_auto` + `tierra/m_auto`: a los 3 minutos el narrador completa lo pendiente (nadie se atora).
- Las tareas guardan su estado en el marcador `biblia_mision` (#t1, #t2, #t3, #suma).
- `cancelar_todo` apaga la barra y las revisiones programadas.

Para una mision nueva: copiar ese patron, cambiando tareas, textos y tiempos.

## Motor generico (desde 0.3.0)

Funciones reutilizables en `biblia:mision/` (usadas por Noe; Genesis 4 usa aun su version propia):
- `mision/mostrar {titulo:"..."}`: reinicia #t1..#t3 y #suma y muestra el marcador lateral.
- `mision/linea {i:1,orden:3,texto:"..."}`: agrega una tarea pendiente.
- `mision/ok {i:1,texto:"..."}`: la marca en verde, quita el texto flotante con tag `biblia_rotulo_t<i>` y suena.
- `mision/titulo {titulo:"... 1/3"}`: cambia el titulo (progreso).
- `mision/fin`: quita marcador y textos flotantes de tareas.
