function biblia:babel/en {f:"m2_revisar"}
execute if score #suma biblia_mision matches 1.. run function biblia:capitulo/gen_11_m2_listo
execute unless score #suma biblia_mision matches 1.. run schedule function biblia:capitulo/gen_11_m2_check 20t
