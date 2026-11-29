# Pilar 4: Heber.
function biblia:babel/en_pilar {x:-3,xc:-2.5,nombre:"Heber",edad:"464"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:16-17: Heber vivio 464 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p5 120t
