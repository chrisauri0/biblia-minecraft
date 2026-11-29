# Genesis 11:8: Dios los esparce. Los constructores desaparecen y la torre queda sin terminar.
execute as @e[tag=biblia_b1] at @s run particle minecraft:cloud ~ ~1 ~ 0.4 0.8 0.4 0.05 30
execute as @e[tag=biblia_b2] at @s run particle minecraft:cloud ~ ~1 ~ 0.4 0.8 0.4 0.05 30
execute as @e[tag=biblia_b3] at @s run particle minecraft:cloud ~ ~1 ~ 0.4 0.8 0.4 0.05 30
execute as @e[tag=biblia_b4] at @s run particle minecraft:cloud ~ ~1 ~ 0.4 0.8 0.4 0.05 30
kill @e[tag=biblia_b1]
kill @e[tag=biblia_b2]
kill @e[tag=biblia_b3]
kill @e[tag=biblia_b4]
kill @e[tag=biblia_palabra]
playsound minecraft:entity.illusioner.mirror_move master @a ~ ~5 ~-8 3 0.6
summon minecraft:text_display ~0.5 ~2.6 ~3.5 {Tags:["biblia_babel"],billboard:"center",text:"Babel"}
