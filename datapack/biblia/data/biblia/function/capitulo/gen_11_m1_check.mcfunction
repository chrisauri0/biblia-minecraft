function biblia:babel/en {f:"m1_revisar"}
execute if score #suma biblia_mision matches 2.. run function biblia:capitulo/gen_11_m1_listo
execute unless score #suma biblia_mision matches 2.. run schedule function biblia:capitulo/gen_11_m1_check 20t
