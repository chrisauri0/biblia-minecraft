# Ejecuta biblia:diluvio/<f> en el centro de la zona del diluvio (2600, 64, 900), 100 bloques al este de Nod.
# PRUEBA: coordenadas provisionales (mundo de vacio). Cambiar aqui y en load.mcfunction (forceload).
# OJO: scripts/generar-diluvio.py usa coordenadas relativas a este centro.
$execute in minecraft:overworld positioned 2600 64 900 run function biblia:diluvio/$(f)
