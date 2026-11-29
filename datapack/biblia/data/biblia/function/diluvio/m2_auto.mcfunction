# Salida de emergencia de la mision 2: los animales entran solos y los jugadores tambien.
execute positioned ~-14 ~1 ~-3 as @e[tag=biblia_animal] unless entity @s[dx=28,dy=5,dz=5] run tp @s ~6 ~ ~3
execute as @a[scores={biblia_cap=6}] run function biblia:diluvio/meter
