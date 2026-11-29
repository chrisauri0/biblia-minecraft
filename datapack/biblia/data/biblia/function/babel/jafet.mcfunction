# Campamento de Jafet (Genesis 10:2-5).
fill ~-18 ~0 ~12 ~-14 ~2 ~16 minecraft:white_wool hollow
fill ~-16 ~0 ~16 ~-16 ~1 ~16 minecraft:air
summon minecraft:text_display ~-15.5 ~4.5 ~14.5 {Tags:["biblia_babel"],billboard:"center",text:"Hijos de Jafet\nGomer, Magog, Madai\nJavan, Tubal, Mesec, Tiras"}
summon minecraft:villager ~-13 ~0 ~17 {Tags:["biblia_babel","biblia_jafet"],CustomName:"Jafet",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
playsound minecraft:block.wool.place master @a ~-16 ~1 ~14 3 0.8
