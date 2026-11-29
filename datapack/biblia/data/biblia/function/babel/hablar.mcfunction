# Un constructor habla en otra lengua (macro: i, palabra). Se ejecuta en la posicion del constructor.
$scoreboard players set #b$(i) biblia_mision 1
$summon minecraft:text_display ~ ~2.7 ~ {Tags:["biblia_babel","biblia_palabra"],billboard:"center",text:"$(palabra)"}
particle minecraft:note ~ ~2.3 ~ 0.4 0.3 0.4 1 6
playsound minecraft:entity.villager.ambient master @a ~ ~1 ~ 1.5 0.6
