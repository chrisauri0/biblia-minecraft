# Genesis 7:10-12: comienza el diluvio. El agua sube una capa cada 2 segundos y el arca flota.
weather thunder
effect give @a[scores={biblia_cap=6}] minecraft:water_breathing 900 0 true
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"El diluvio",ref:"Genesis 7:10-12",texto:"Fueron rotas todas las fuentes del grande abismo y las cataratas de los cielos fueron abiertas. Y llovio sobre la tierra cuarenta dias y cuarenta noches."}
scoreboard players set #capa biblia_mision 0
schedule function biblia:capitulo/gen_06_capa 100t
