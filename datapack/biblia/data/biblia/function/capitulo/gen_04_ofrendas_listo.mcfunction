# Mision completada: Dios acepta la ofrenda de Abel y no la de Cain.
schedule clear biblia:capitulo/gen_04_ofrendas_auto
scoreboard objectives setdisplay sidebar
scoreboard players reset * biblia_lista
function biblia:tierra/en {f:"rotulos_fin"}
function biblia:tierra/en {f:"ofrendas_fin"}
execute as @a[scores={biblia_cap=4}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Dios mira",ref:"Genesis 4:4-5",texto:"Dios miro con agrado a Abel y su ofrenda, pero no a Cain y la suya. Cain se enojo mucho."}
schedule function biblia:capitulo/gen_04_advertencia 400t
