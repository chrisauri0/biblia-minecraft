schedule clear biblia:capitulo/gen_06_m3_auto
function biblia:mision/fin
function biblia:diluvio/en {f:"altar_fin"}
function biblia:diluvio/en {f:"spawn_monte"}
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"El altar",ref:"Genesis 8:20-22",texto:"Noe edifico un altar a Dios y ofrecio holocausto. Y Dios dijo: mientras la tierra permanezca, no cesaran la sementera y la siega, el frio y el calor, el verano y el invierno, el dia y la noche."}
schedule function biblia:capitulo/gen_06_pacto 400t
