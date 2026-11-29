# Genesis 3:14: "sobre tu pecho andaras". La serpiente deja de estar erguida.
data merge entity @e[tag=biblia_serpiente,limit=1] {Erguida:0b}
execute as @e[tag=biblia_serpiente] at @s run particle minecraft:smoke ~ ~0.5 ~ 0.4 0.2 0.4 0.01 20
