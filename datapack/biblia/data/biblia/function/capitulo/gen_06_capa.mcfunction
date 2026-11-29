function biblia:diluvio/en {f:"capa"}
scoreboard players add #capa biblia_mision 1
execute if score #capa biblia_mision matches ..14 run schedule function biblia:capitulo/gen_06_capa 40t
execute if score #capa biblia_mision matches 15.. run schedule function biblia:capitulo/gen_06_alto 60t
