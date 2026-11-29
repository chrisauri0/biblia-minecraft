# Fin de Genesis 6-9 y del tramo actual.
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Sem, Cam y Jafet",ref:"Genesis 9:18-19, 28-29",texto:"Los hijos de Noe que salieron del arca fueron Sem, Cam y Jafet, y de ellos fue llena toda la tierra. Noe vivio despues del diluvio trescientos cincuenta anos, y murio."}
tellraw @a[scores={biblia_cap=6}] {"text":"(Prueba) Fin del tramo actual. Siguiente: Genesis 10-11, la torre de Babel.","color":"gray"}
scoreboard players set @a[scores={biblia_cap=6}] biblia_cap 7
