# Changelog

## 0.1.0 (prototipo, sin publicar)

- Proyecto base del mod de Fabric para Minecraft 26.2.
- Datapack con marcadores de capitulo, salto por `/trigger biblia_saltar`, dimension `biblia:genesis` y un primer paso de Genesis 1 (dia 1).

## 0.1.5 (prototipo)

- Genesis 1 completo en borrador: dias 2 a 7 (cielo azul, oceano, isla con arboles, sol/luna/estrellas, peces y aves, animales, Adan y Eva, descanso), luego paso al Eden.
- La timeline del cielo se genera con `scripts/generar-timeline.py`.
- El capitulo se puede repetir (limpia lo construido) y gen_02 cancela lo programado.
- 0.1.6: fondo marino con corales, algas y pepinos; mas variedad de peces; menos pasto, mas flores y 10 tipos de arboles (scripts/generar-escenas.py).
- 0.1.7: Genesis 2 y 3 (Eden) como escena narrada: jardin, rios, dos arboles, Adan, animales, Eva, serpiente, expulsion. Funcion central biblia:eden/en.
- 0.1.8: el Eden usa altura fija y=64 (mundo superplano de vacio) y camino de salida.
- 0.1.9: Genesis 4 (Cain y Abel, ciudad de Enoc) y Genesis 5 (genealogia en pilares) en la Tierra de Nod, via biblia:tierra/en.
- 0.2.0: motor de misiones compartidas (barra de objetivos, tareas detectadas, salida de emergencia). Genesis 4: mision de las ofrendas.
- 0.2.1: misiones con marcador lateral + actionbar (sin bossbar) y textos flotantes en Genesis 4 y en el Eden (arboles y rios).
- 0.2.2: sin actionbar; un texto flotante por tarea que desaparece al cumplirla; lista lateral corta; chat solo con instrucciones y relato 7 s despues.
- 0.3.0: Genesis 6-9 (Noe): 3 misiones (construir el arca por etapas, animales al arca, salir y altar), diluvio por capas con el arca flotando, monte Ararat, cuervo y paloma, arcoiris. Motor de misiones generico en biblia:mision/.
- 0.4.0: Genesis 10-11: campamentos de Jafet, Cam y Sem; Babel con 2 misiones (ladrillos y la confusion de lenguas), torre que crece por niveles, dispersion; generaciones de Sem a Tare en pilares; salida de Ur a Haran.
- 0.5.0: el mod agrega personajes con skin propia (biblia:personaje y biblia:personaje_delgado); Adan, Eva, Cain y Abel ya los usan. Skins base generadas con scripts/generar-skins.py.
- 0.5.1: serpiente con modelo propio (erguida y arrastrandose tras Genesis 3:14) y querubin con alas y espada de fuego; script de instalacion del mod toma el jar mas nuevo.
