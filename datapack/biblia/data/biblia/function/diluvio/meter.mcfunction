# Si el jugador (@s) no esta dentro del arca, lo mete. Contexto: centro de la zona.
execute positioned ~-14 ~1 ~-3 unless entity @s[dx=28,dy=5,dz=5] run tp @s ~14 ~ ~3
