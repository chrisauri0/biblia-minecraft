# Genesis 7:16: Dios cierra la puerta. Todos los animales y jugadores quedan dentro.
execute positioned ~-14 ~1 ~-3 as @e[tag=biblia_animal] unless entity @s[dx=28,dy=5,dz=5] run tp @s ~6 ~ ~3
execute as @a[scores={biblia_cap=6}] run function biblia:diluvio/meter
fill ~0 ~1 ~4 ~0 ~2 ~4 minecraft:spruce_planks
playsound minecraft:block.wooden_door.close master @a ~0 ~1 ~4 3 0.5
