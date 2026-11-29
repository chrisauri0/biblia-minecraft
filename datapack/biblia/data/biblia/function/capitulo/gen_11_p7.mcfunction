# Pilar 7: Serug.
function biblia:babel/en_pilar {x:6,xc:6.5,nombre:"Serug",edad:"230"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:22-23: Serug vivio 230 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p8 120t
