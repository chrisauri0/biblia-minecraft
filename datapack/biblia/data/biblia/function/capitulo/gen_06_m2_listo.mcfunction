schedule clear biblia:capitulo/gen_06_m2_auto
function biblia:mision/fin
function biblia:diluvio/en {f:"cerrar"}
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Dios cerro la puerta",ref:"Genesis 7:13-16",texto:"Aquel mismo dia entraron en el arca Noe, sus hijos Sem, Cam y Jafet, su mujer y las mujeres de sus hijos. Y Dios cerro la puerta."}
schedule function biblia:capitulo/gen_06_lluvia 300t
