# Genesis 10-11: las naciones, Babel y las generaciones de Sem. Se ejecuta como el jugador.
# Textos: parafrasis (pendiente RV1909, ver docs/fuentes-biblicas.md).
function biblia:capitulo/cancelar_todo
scoreboard players set @s biblia_cap 7
time of minecraft:overworld set 1000
weather clear
function biblia:babel/en {f:"limpiar"}
function biblia:babel/en {f:"base"}
function biblia:babel/en {f:"llegada"}
title @s times 20 100 20
function biblia:capitulo/gen_01_aviso {titulo:"Las naciones",ref:"Genesis 10:1",texto:"Estas son las generaciones de los hijos de Noe: Sem, Cam y Jafet, a quienes nacieron hijos despues del diluvio."}
schedule function biblia:capitulo/gen_10_jafet 300t
