function biblia:diluvio/en {f:"m2_revisar"}
execute if score #suma biblia_mision matches 2.. run function biblia:capitulo/gen_06_m2_listo
execute unless score #suma biblia_mision matches 2.. run schedule function biblia:capitulo/gen_06_m2_check 20t
