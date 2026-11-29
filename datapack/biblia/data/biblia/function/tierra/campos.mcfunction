# Campo de trigo de Cain (noroeste) y corral de Abel (noreste).
fill ~-14 ~-1 ~-14 ~-5 ~-1 ~-6 minecraft:farmland
fill ~-10 ~-1 ~-14 ~-10 ~-1 ~-6 minecraft:water
fill ~-14 ~ ~-14 ~-5 ~ ~-6 minecraft:wheat[age=7]
fill ~-10 ~ ~-14 ~-10 ~ ~-6 minecraft:air
fill ~6 ~ ~-14 ~14 ~ ~-6 minecraft:oak_fence outline
setblock ~6 ~ ~-10 minecraft:oak_fence_gate[facing=west]
summon minecraft:text_display ~-9.5 ~2.5 ~-5.5 {Tags:["biblia_tierra"],billboard:"center",text:"Campo de Cain"}
summon minecraft:text_display ~10.5 ~2.5 ~-5.5 {Tags:["biblia_tierra"],billboard:"center",text:"Corral de Abel"}
