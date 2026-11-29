# Genesis 4:3-5 (servidor): MISION de las ofrendas (compartida). Se completa con 3 tareas o a los 3 minutos.
function biblia:tierra/en {f:"altares"}
function biblia:tierra/en {f:"m_inicio"}
schedule function biblia:capitulo/gen_04_ofrendas_check 20t
schedule function biblia:capitulo/gen_04_ofrendas_auto 3600t
# El relato llega 7 segundos despues de las instrucciones, para que no se amontonen
schedule function biblia:capitulo/gen_04_ofrendas_relato 140t
