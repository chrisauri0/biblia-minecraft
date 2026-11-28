# Genesis 4:3-5 (servidor): MISION de las ofrendas (compartida). Se completa con 3 tareas o a los 3 minutos.
function biblia:tierra/en {f:"altares"}
function biblia:tierra/en {f:"m_inicio"}
execute as @a[scores={biblia_cap=4}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Las ofrendas",ref:"Genesis 4:3-5",texto:"Pasado el tiempo, Cain trajo del fruto de la tierra una ofrenda y Abel de los primogenitos de sus ovejas. Ayuda a los dos hermanos a preparar sus ofrendas."}
schedule function biblia:capitulo/gen_04_ofrendas_check 20t
schedule function biblia:capitulo/gen_04_ofrendas_auto 3600t
