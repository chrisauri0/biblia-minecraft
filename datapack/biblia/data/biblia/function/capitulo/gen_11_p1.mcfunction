# Pilar 1: Sem.
function biblia:babel/en_pilar {x:-12,xc:-11.5,nombre:"Sem",edad:"600"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:10-11: Sem vivio 600 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p2 120t
