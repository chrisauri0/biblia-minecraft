# Revisa la mision cada segundo. Se ejecuta como el servidor.
function biblia:tierra/en {f:"m_ofrendas"}
execute if score #suma biblia_mision matches 3.. run function biblia:capitulo/gen_04_ofrendas_listo
execute unless score #suma biblia_mision matches 3.. run schedule function biblia:capitulo/gen_04_ofrendas_check 20t
