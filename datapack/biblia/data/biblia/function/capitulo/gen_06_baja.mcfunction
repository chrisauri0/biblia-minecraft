function biblia:diluvio/en {f:"baja"}
execute if score #capa biblia_mision matches 9 as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Ararat",ref:"Genesis 8:4-5",texto:"En el mes septimo reposo el arca sobre los montes de Ararat. Y en el mes decimo se descubrieron las cimas de los montes."}
scoreboard players remove #capa biblia_mision 1
execute if score #capa biblia_mision matches 0.. run schedule function biblia:capitulo/gen_06_baja 40t
execute if score #capa biblia_mision matches ..-1 run schedule function biblia:capitulo/gen_06_aves 60t
