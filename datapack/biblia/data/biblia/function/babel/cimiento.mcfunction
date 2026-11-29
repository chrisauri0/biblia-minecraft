# Cimiento de la torre y obrador: horno, mesa, barril y la marca donde va el primer bloque.
fill ~-10 ~0 ~-18 ~10 ~0 ~2 minecraft:bricks
fill ~-9 ~0 ~-17 ~9 ~0 ~1 minecraft:air
setblock ~-8 ~0 ~6 minecraft:furnace[facing=south]
setblock ~-7 ~0 ~6 minecraft:crafting_table
setblock ~-6 ~0 ~6 minecraft:barrel[facing=up]
setblock ~0 ~-1 ~4 minecraft:chiseled_stone_bricks
summon minecraft:text_display ~-6.5 ~2.4 ~7.5 {Tags:["biblia_babel"],billboard:"center",text:"Obrador"}
