#!/bin/bash

# Script para ejecutar todas las pruebas del analizador sintáctico
# LAB03 - Compiladores

echo "=========================================="
echo "  PRUEBAS DEL ANALIZADOR SINTÁCTICO"
echo "  LAB03 - Python Subset Parser"
echo "=========================================="
echo ""

# Nombre del ejecutable (ajustar según apellidos)
EJECUTABLE="LAB03_Apellido1_Apellido2_Apellido3_Apellido4"

# Verificar que el ejecutable existe
if [ ! -f "$EJECUTABLE" ]; then
    echo "ERROR: No se encuentra el ejecutable '$EJECUTABLE'"
    echo "Por favor, ejecuta 'make' primero para compilar el proyecto"
    exit 1
fi

# Función para ejecutar una prueba
ejecutar_prueba() {
    local archivo=$1
    local descripcion=$2
    local esperado=$3

    echo "=========================================="
    echo "Prueba: $descripcion"
    echo "Archivo: $archivo"
    echo "=========================================="

    if [ ! -f "$archivo" ]; then
        echo "ERROR: No se encuentra el archivo '$archivo'"
        echo ""
        return
    fi

    echo ""
    echo "--- Contenido del archivo ---"
    cat -n "$archivo"
    echo ""

    echo "--- Ejecutando analizador ---"
    ./"$EJECUTABLE" "$archivo"

    echo ""
    echo "--- Resultado (salida.txt) ---"
    cat salida.txt
    echo ""

    echo "Resultado esperado: $esperado"
    echo ""
}

# Ejecutar todas las pruebas
ejecutar_prueba "prueba1.py" "Ejemplo 1 del enunciado (SIN ERRORES)" "0 errores"

ejecutar_prueba "prueba2.py" "Ejemplo 2 del enunciado (CON ERRORES)" "líneas 1, 3, 4 con errores"

ejecutar_prueba "prueba3.py" "Múltiples estructuras (SIN ERRORES)" "0 errores"

ejecutar_prueba "prueba4.py" "Errores variados (CON ERRORES)" "múltiples líneas con errores"

ejecutar_prueba "prueba5.py" "Expresiones complejas (SIN ERRORES)" "0 errores"

echo "=========================================="
echo "  PRUEBAS COMPLETADAS"
echo "=========================================="
echo ""
echo "Notas:"
echo "- Los resultados se guardan en salida.txt"
echo "- Cada ejecución sobrescribe el archivo anterior"
echo "- Para ver los detalles de cada prueba, revisar la salida anterior"
echo ""
