schedule clear biblia:capitulo/gen_06_m1_auto
function biblia:mision/fin
function biblia:diluvio/en {f:"etapa3"}
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"Conforme a todo",ref:"Genesis 6:22",texto:"Y lo hizo asi Noe: hizo conforme a todo lo que Dios le mando."}
schedule function biblia:capitulo/gen_06_m2 300t
