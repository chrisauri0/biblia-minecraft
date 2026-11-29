# Pilar 5: Peleg.
function biblia:babel/en_pilar {x:0,xc:0.5,nombre:"Peleg",edad:"239"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 10:25; 11:18-19: Peleg vivio 239 anos; en sus dias fue repartida la tierra.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p6 120t
