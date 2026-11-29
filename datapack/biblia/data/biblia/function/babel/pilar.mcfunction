# Pilar con nombre y anos (macro: x, xc = centro del bloque, nombre, edad). Fila en z = +8.
$fill ~$(x) ~0 ~8 ~$(x) ~3 ~8 minecraft:sandstone
$setblock ~$(x) ~4 ~8 minecraft:lantern
$summon minecraft:text_display ~$(xc) ~5.2 ~8.5 {Tags:["biblia_babel"],billboard:"center",text:"$(nombre)\n$(edad) anos"}
$playsound minecraft:block.note_block.bell master @a ~$(xc) ~2 ~8.5 2 1
