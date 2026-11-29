# Mision 1 (servidor): construir el arca. Instrucciones ya; relato 7 s despues.
function biblia:diluvio/en {f:"m1_inicio"}
schedule function biblia:capitulo/gen_06_m1_check 20t
schedule function biblia:capitulo/gen_06_m1_relato 140t
schedule function biblia:capitulo/gen_06_m1_auto 3600t
