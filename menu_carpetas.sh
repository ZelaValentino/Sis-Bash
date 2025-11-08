#!/bin/bash

WORKSPACE="$(pwd)/tp_carpetas_$USER"
mkdir -p "$WORKSPACE"
cd "$WORKSPACE"

validar_nombre() {
    local n="$1"
    n="$(echo "$n" | xargs)"
    if [[ -z "$n" || "$n" == ".." || "$n" == */* ]]; then
        return 1
    fi
    return 0
}

crear() {
    read -p "Nombre a crear: " nombre
    if ! validar_nombre "$nombre"; then
        echo "Nombre inválido."
        return
    fi
    if [ -d "$nombre" ]; then
        echo "Ya existe."
    else
        mkdir "$nombre" && echo "Creada."
    fi
}

listar() {
    echo "Carpetas:"
    find . -maxdepth 1 -type d ! -name '.' -exec basename {} \;
}

renombrar() {
    read -p "Origen: " o
    read -p "Destino: " d
    if ! validar_nombre "$o" || ! validar_nombre "$d"; then
        echo "Nombres inválidos."
        return
    fi
    if [ ! -d "$o" ]; then
        echo "Origen no existe."
        return
    fi
    if [ -d "$d" ]; then
        echo "Destino ya existe."
        return
    fi
    mv "$o" "$d" && echo "Renombrada."
}

borrar() {
    read -p "Nombre a borrar: " n
    if ! validar_nombre "$n"; then
        echo "Nombre inválido."
        return
    fi
    if [ ! -d "$n" ]; then
        echo "No existe."
        return
    fi
    if rmdir "$n" 2>/dev/null; then
        echo "Borrada (vacía)."
    else
        read -p "No está vacía. Forzar? (S/N): " r
        if [[ "$r" =~ ^[Ss]$ ]]; then
            rm -rf "$n" && echo "Borrada forzadamente."
        else
            echo "Cancelado."
        fi
    fi
}

# menú
while true; do
    echo ""
    echo "1) Crear  2) Listar  3) Renombrar  4) Borrar  5) Salir"
    read -p "Elige: " opt
    case "$opt" in
        1) crear ;;
        2) listar ;;
        3) renombrar ;;
        4) borrar ;;
        5) echo "Adiós"; break ;;
        *) echo "Opción inválida." ;;
    esac
done
