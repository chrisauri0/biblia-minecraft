# Fin de Genesis 5: pasan a Noe (Genesis 6).
execute as @a[scores={biblia_cap=5}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Noe",ref:"Genesis 5:28-29",texto:"Lamec dijo de su hijo Noe: este nos aliviara de nuestra obra y del trabajo de nuestras manos en la tierra que Dios maldijo."}
scoreboard players set @a[scores={biblia_cap=5}] biblia_cap 6
schedule function biblia:capitulo/gen_06_inicio 300t
