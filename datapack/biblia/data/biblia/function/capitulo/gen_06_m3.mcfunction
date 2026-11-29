# Mision 3 (servidor): salir del arca y edificar el altar.
function biblia:diluvio/en {f:"abrir"}
function biblia:diluvio/en {f:"m3_inicio"}
schedule function biblia:capitulo/gen_06_m3_check 20t
schedule function biblia:capitulo/gen_06_m3_relato 140t
schedule function biblia:capitulo/gen_06_m3_auto 3600t
