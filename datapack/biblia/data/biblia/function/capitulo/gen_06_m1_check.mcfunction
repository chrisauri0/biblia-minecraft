function biblia:diluvio/en {f:"m1_revisar"}
execute if score #suma biblia_mision matches 3.. run function biblia:capitulo/gen_06_m1_listo
execute unless score #suma biblia_mision matches 3.. run schedule function biblia:capitulo/gen_06_m1_check 20t
