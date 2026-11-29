# Mision 2 (servidor): los animales entran al arca.
function biblia:diluvio/en {f:"m2_inicio"}
schedule function biblia:capitulo/gen_06_m2_check 20t
schedule function biblia:capitulo/gen_06_m2_relato 140t
schedule function biblia:capitulo/gen_06_m2_auto 3600t
