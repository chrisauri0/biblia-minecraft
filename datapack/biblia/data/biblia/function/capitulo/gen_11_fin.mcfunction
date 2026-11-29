# Fin de Genesis 11 y del tramo actual.
execute as @a[scores={biblia_cap=7}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"De Ur a Haran",ref:"Genesis 11:27-32",texto:"Tare engendro a Abram, a Nacor y a Haran, y Haran engendro a Lot. Sarai, mujer de Abram, era esteril. Tare tomo a Abram, a Sarai y a Lot, y salieron de Ur de los caldeos para ir a Canaan; llegaron a Haran y habitaron alli. Y murio Tare en Haran."}
tellraw @a[scores={biblia_cap=7}] {"text":"(Prueba) Fin del tramo actual. Siguiente: Genesis 12, el llamado de Abram.","color":"gray"}
scoreboard players set @a[scores={biblia_cap=7}] biblia_cap 8
