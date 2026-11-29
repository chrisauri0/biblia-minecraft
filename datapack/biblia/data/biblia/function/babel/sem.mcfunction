# Campamento de Sem (Genesis 10:21-31).
fill ~-2 ~0 ~12 ~2 ~2 ~16 minecraft:light_blue_wool hollow
fill ~0 ~0 ~16 ~0 ~1 ~16 minecraft:air
summon minecraft:text_display ~0.5 ~4.5 ~14.5 {Tags:["biblia_babel"],billboard:"center",text:"Hijos de Sem\nElam, Asur, Arfaxad\nLud, Aram"}
summon minecraft:villager ~3 ~0 ~17 {Tags:["biblia_babel","biblia_sem"],CustomName:"Sem",CustomNameVisible:1b,NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b}
playsound minecraft:block.wool.place master @a ~0 ~1 ~14 3 0.8
