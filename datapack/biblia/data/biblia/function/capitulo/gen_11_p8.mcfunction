# Pilar 8: Nacor.
function biblia:babel/en_pilar {x:9,xc:9.5,nombre:"Nacor",edad:"148"}
execute as @a[scores={biblia_cap=7}] at @s run tellraw @s {"text":"Genesis 11:24-25: Nacor vivio 148 anos.","color":"yellow"}
schedule function biblia:capitulo/gen_11_p9 120t
