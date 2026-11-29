function biblia:diluvio/en {f:"arcoiris"}
execute as @a[scores={biblia_cap=6}] at @s run playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 1 1
execute as @a[scores={biblia_cap=6}] at @s run function biblia:capitulo/gen_01_aviso {titulo:"El pacto",ref:"Genesis 9:8-17",texto:"Dios dijo: establezco mi pacto con vosotros, y no habra mas diluvio para destruir la tierra. Mi arco he puesto en las nubes, por senal del pacto entre mi y la tierra."}
schedule function biblia:capitulo/gen_06_fin 500t
