# Campamento de Cam (Genesis 10:6-20).
fill ~14 ~0 ~12 ~18 ~2 ~16 minecraft:red_wool hollow
fill ~16 ~0 ~16 ~16 ~1 ~16 minecraft:air
summon minecraft:text_display ~16.5 ~4.5 ~14.5 {Tags:["biblia_babel"],billboard:"center",text:"Hijos de Cam\nCus, Mizraim, Fut, Canaan\nNimrod: Babel y Ninive"}
summon minecraft:villager ~19 ~0 ~17 {Tags:["biblia_babel","biblia_cam"],CustomName:"Cam",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
playsound minecraft:block.wool.place master @a ~16 ~1 ~14 3 0.8
