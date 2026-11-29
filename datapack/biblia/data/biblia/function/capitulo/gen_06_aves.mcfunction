weather clear
function biblia:diluvio/en {f:"aves"}
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"El cuervo y la paloma",ref:"Genesis 8:6-12",texto:"Noe abrio la ventana y envio un cuervo, que iba y volvia. Despues envio una paloma, que volvio con una hoja de olivo en el pico. Asi supo Noe que las aguas se habian retirado."}
schedule function biblia:capitulo/gen_06_m3 400t
