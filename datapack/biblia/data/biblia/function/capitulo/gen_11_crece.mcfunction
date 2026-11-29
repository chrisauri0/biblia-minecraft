# La torre crece sola, un nivel cada 2 segundos, hasta los andamios de la cima.
function biblia:babel/en {f:"crece"}
scoreboard players add #capa biblia_mision 1
execute if score #capa biblia_mision matches ..7 run schedule function biblia:capitulo/gen_11_crece 40t
execute if score #capa biblia_mision matches 8.. run schedule function biblia:capitulo/gen_11_m2 200t
