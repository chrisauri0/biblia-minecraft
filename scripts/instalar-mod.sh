#!/usr/bin/env bash
# Copia el .jar compilado del mod a la carpeta mods de una instancia.
# Uso: scripts/instalar-mod.sh <carpeta mods de la instancia>
# Primero compila con: ./gradlew build
set -euo pipefail

mods="${1:?Uso: $0 <carpeta mods de la instancia>}"
aqui="$(cd "$(dirname "$0")/.." && pwd)"

jar="$(ls -t "$aqui"/build/libs/biblia-*.jar 2>/dev/null | grep -v -- '-sources.jar' | head -n1 || true)"
if [ -z "$jar" ]; then
  echo "No hay .jar en build/libs. Compila primero con ./gradlew build" >&2
  exit 1
fi

mkdir -p "$mods"
rm -f "$mods"/biblia-*.jar
cp "$jar" "$mods/"
echo "Mod instalado: $mods/$(basename "$jar")"
