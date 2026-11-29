# Puerta oriental custodiada (Genesis 3:24): linea de fuego y el querubin con alas y espada de fuego.
# Las llamas de la espada las dibuja tick.mcfunction para cada entidad con tag biblia_guardia.
fill ~14 ~-1 ~-3 ~14 ~-1 ~3 minecraft:netherrack
fill ~14 ~ ~-3 ~14 ~ ~3 minecraft:fire
summon biblia:personaje ~15 ~ ~0 {Skin:"querubin",Tags:["biblia_eden","biblia_guardia"],CustomName:"Querubin",CustomNameVisible:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,equipment:{mainhand:{id:"minecraft:golden_sword",count:1},chest:{id:"minecraft:elytra",count:1}},drop_chances:{mainhand:0.0f,chest:0.0f}}
particle minecraft:flame ~15 ~2 ~0 0.4 0.8 0.4 0.05 40
playsound minecraft:item.firecharge.use master @a ~14 ~ ~0 3 0.6
