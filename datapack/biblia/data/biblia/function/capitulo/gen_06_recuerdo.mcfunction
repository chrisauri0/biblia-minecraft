# Genesis 8:1-3: las aguas bajan. Aparece el monte bajo el arca.
weather rain
function biblia:diluvio/en {f:"monte"}
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Dios se acordo de Noe",ref:"Genesis 8:1-3",texto:"Dios se acordo de Noe y de todos los animales que estaban con el en el arca. Hizo pasar un viento sobre la tierra, y las aguas decrecieron."}
scoreboard players set #capa biblia_mision 14
schedule function biblia:capitulo/gen_06_baja 100t
