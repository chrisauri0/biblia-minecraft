# Pilar 2: Arfaxad.
function biblia:babel/en_pilar {x:-9,xc:-8.5,nombre:"Arfaxad",edad:"438"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:12-13: Arfaxad vivio 438 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p3 120t
