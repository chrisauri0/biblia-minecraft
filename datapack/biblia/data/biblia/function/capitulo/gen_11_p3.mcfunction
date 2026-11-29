# Pilar 3: Sala.
function biblia:babel/en_pilar {x:-6,xc:-5.5,nombre:"Sala",edad:"433"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:14-15: Sala vivio 433 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p4 120t
