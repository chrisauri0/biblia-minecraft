# Personajes con skin propia (mod)

El mod agrega dos entidades con modelo de jugador:
- `biblia:personaje` (brazos anchos)
- `biblia:personaje_delgado` (brazos delgados)

La skin se elige con la etiqueta NBT `Skin`; es el nombre del archivo sin `.png`:

    summon biblia:personaje ~ ~ ~ {Skin:"adan",CustomName:"Adan",CustomNameVisible:1b,Invulnerable:1b}

Los personajes no caminan; miran a los jugadores cercanos. La historia los mueve con comandos (tp).

## Agregar o editar una skin
1. Archivo de 64x64 con el formato normal de skin de jugador de Minecraft.
2. Guardarlo en `src/main/resources/assets/biblia/textures/entity/personaje/<nombre>.png` (minusculas, sin espacios).
3. Compilar el mod (`./gradlew build`) e instalarlo.

Las skins base salen de `scripts/generar-skins.py` (pixel art simple). Para retocarlas, abre el PNG en un editor de
skins o en Blockbench. OJO: si vuelves a correr el script, sobrescribe los PNG; quita del script los personajes que ya retocaste.

## Serpiente (Genesis 3)
Entidad `biblia:serpiente` con modelo propio (segmentos que ondulan, lengua). NBT `Erguida:1b` levanta la parte delantera.
Textura: `assets/biblia/textures/entity/serpiente.png` (64x32; la genera `scripts/generar-skins.py`).

## Querubin
`biblia:personaje` con `Skin:"querubin"`, elitros en el pecho (alas) y espada dorada; las llamas de la espada salen de `tick.mcfunction`.
