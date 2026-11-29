function biblia:diluvio/en {f:"m3_revisar"}
execute if score #suma biblia_mision matches 2.. run function biblia:capitulo/gen_06_m3_listo
execute unless score #suma biblia_mision matches 2.. run schedule function biblia:capitulo/gen_06_m3_check 20t
