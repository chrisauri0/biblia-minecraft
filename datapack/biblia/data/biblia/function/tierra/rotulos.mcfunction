# Un texto flotante por tarea; cada uno desaparece cuando se cumple (tN_ok). Posicion = centro de la Tierra de Nod.
kill @e[tag=biblia_rotulo_mision]
summon minecraft:text_display ~3.5 ~3.6 ~-0.5 {Tags:["biblia_tierra","biblia_rotulo_mision","biblia_rotulo_t1"],billboard:"center",text:"Lleva una oveja aqui"}
summon minecraft:text_display ~3.5 ~2.9 ~-0.5 {Tags:["biblia_tierra","biblia_rotulo_mision","biblia_rotulo_t2"],billboard:"center",text:"Enciende la fogata"}
summon minecraft:text_display ~-2.5 ~3 ~-0.5 {Tags:["biblia_tierra","biblia_rotulo_mision","biblia_rotulo_t3"],billboard:"center",text:"Deja trigo aqui"}
