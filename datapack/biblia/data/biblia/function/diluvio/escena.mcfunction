# Escena inicial: base del arca, taller, arboles para talar, campo de trigo y la familia de Noe.
# Arca, etapa 0: piso y paredes bajas, con la entrada abierta al sur
fill ~-15 ~0 ~-4 ~15 ~0 ~4 minecraft:spruce_planks
fill ~-15 ~1 ~-4 ~15 ~3 ~-4 minecraft:spruce_planks
fill ~-15 ~1 ~4 ~15 ~3 ~4 minecraft:spruce_planks
fill ~-15 ~1 ~-3 ~-15 ~3 ~3 minecraft:spruce_planks
fill ~15 ~1 ~-3 ~15 ~3 ~3 minecraft:spruce_planks
fill ~0 ~1 ~4 ~0 ~2 ~4 minecraft:air
setblock ~1 ~1 ~3 minecraft:barrel[facing=up]
# Taller
setblock ~-6 ~0 ~8 minecraft:barrel[facing=up]
setblock ~-7 ~0 ~8 minecraft:crafting_table
summon minecraft:text_display ~-6.5 ~2.2 ~9.5 {Tags:["biblia_diluvio"],billboard:"center",text:"Taller"}
# Arboles para talar
fill ~-17 ~3 ~12 ~-13 ~4 ~16 minecraft:oak_leaves
fill ~-16 ~5 ~13 ~-14 ~5 ~15 minecraft:oak_leaves
fill ~-15 ~0 ~14 ~-15 ~4 ~14 minecraft:oak_log
fill ~-12 ~3 ~17 ~-8 ~4 ~21 minecraft:oak_leaves
fill ~-11 ~5 ~18 ~-9 ~5 ~20 minecraft:oak_leaves
fill ~-10 ~0 ~19 ~-10 ~4 ~19 minecraft:oak_log
fill ~-21 ~3 ~18 ~-17 ~4 ~22 minecraft:oak_leaves
fill ~-20 ~5 ~19 ~-18 ~5 ~21 minecraft:oak_leaves
fill ~-19 ~0 ~20 ~-19 ~4 ~20 minecraft:oak_log
fill ~-7 ~3 ~14 ~-3 ~4 ~18 minecraft:oak_leaves
fill ~-6 ~5 ~15 ~-4 ~5 ~17 minecraft:oak_leaves
fill ~-5 ~0 ~16 ~-5 ~4 ~16 minecraft:oak_log
# Campo de trigo
fill ~6 ~-1 ~11 ~14 ~-1 ~16 minecraft:farmland
fill ~10 ~-1 ~11 ~10 ~-1 ~16 minecraft:water
fill ~6 ~0 ~11 ~14 ~0 ~16 minecraft:wheat[age=7]
fill ~10 ~0 ~11 ~10 ~0 ~16 minecraft:air
# Familia de Noe (placeholders)
summon minecraft:villager ~-3 ~0 ~7 {Tags:["biblia_diluvio","biblia_familia","biblia_f1"],CustomName:"Noe",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~-2 ~0 ~7 {Tags:["biblia_diluvio","biblia_familia","biblia_f2"],CustomName:"Esposa de Noe",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~2 ~0 ~7 {Tags:["biblia_diluvio","biblia_familia","biblia_f3"],CustomName:"Sem",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~3 ~0 ~7 {Tags:["biblia_diluvio","biblia_familia","biblia_f4"],CustomName:"Cam",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
summon minecraft:villager ~4 ~0 ~7 {Tags:["biblia_diluvio","biblia_familia","biblia_f5"],CustomName:"Jafet",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
