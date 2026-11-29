# Genesis 6-9: Noe y el diluvio. Se ejecuta como el jugador. Tres misiones compartidas.
# Textos: parafrasis (pendiente RV1909, ver docs/fuentes-biblicas.md).
function biblia:capitulo/cancelar_todo
scoreboard players set @s biblia_cap 6
time of minecraft:overworld set 1000
weather clear
function biblia:diluvio/en {f:"limpiar"}
function biblia:diluvio/en {f:"base"}
function biblia:diluvio/en {f:"escena"}
function biblia:diluvio/en {f:"llegada"}
title @s times 20 100 20
function biblia:capitulo/gen_01_aviso {titulo:"Noe",ref:"Genesis 6:1-12",texto:"Los hombres se multiplicaron sobre la tierra, y Dios vio que su maldad era mucha. Pero Noe, varon justo, hallo gracia ante los ojos de Dios."}
schedule function biblia:capitulo/gen_06_m1 300t
