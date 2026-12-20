#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Modo archivo: ./run.sh src/Main.java  (o ./run.sh Main.java desde src/)
if [ "$#" -gt 0 ] && [[ "$1" == *.java ]]; then
    ARCHIVO="$1"
    if [ ! -f "$ARCHIVO" ] && [ -f "src/$ARCHIVO" ]; then
        ARCHIVO="src/$ARCHIVO"
    fi
    if [ ! -f "$ARCHIVO" ]; then
        echo "No existe $1 (ni en el directorio actual ni en src/)"
        exit 1
    fi
    shift
    java "$ARCHIVO" "$@"
    exit 0
fi

# Modo compilado: ./run.sh [Clase]
CLASE="${1:-Main}"
if [ "$#" -gt 0 ]; then
    shift
fi

mapfile -t FUENTES < <(find src -name '*.java' -print)
if [ "${#FUENTES[@]}" -eq 0 ]; then
    echo "No hay archivos .java en src/"
    exit 1
fi

if command -v javac >/dev/null 2>&1; then
    mkdir -p out
    javac -d out "${FUENTES[@]}"
    java -cp out "$CLASE" "$@"
else
    # Sin JDK (solo JRE): ejecutar en modo fuente con java <Archivo>.java
    ARCHIVO="src/$CLASE.java"
    if [ ! -f "$ARCHIVO" ]; then
        echo "javac no está instalado y no existe $ARCHIVO para ejecutar en modo fuente."
        echo "Usá: ./run.sh src/<Archivo>.java"
        exit 1
    fi
    echo "(javac no instalado: ejecutando $ARCHIVO en modo fuente)" >&2
    java "$ARCHIVO" "$@"
fi
