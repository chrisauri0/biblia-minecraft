# Pilar 9: Tare.
function biblia:babel/en_pilar {x:12,xc:12.5,nombre:"Tare",edad:"205"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:26, 32: Tare vivio 205 anos y engendro a Abram, Nacor y Haran.","color":"yellow"}
schedule function biblia:capitulo/gen_11_fin 200t
