# Pilar 6: Reu.
function biblia:babel/en_pilar {x:3,xc:3.5,nombre:"Reu",edad:"239"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:20-21: Reu vivio 239 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p7 120t
