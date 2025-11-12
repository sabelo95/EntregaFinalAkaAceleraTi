#!/bin/bash

# Script para ejecutar todos los tests de todos los microservicios
# Autor: Generado automáticamente
# Fecha: 2024

# Cambiar al directorio del script
cd "$(dirname "$0")"

echo "========================================"
echo "Ejecutando tests de todos los microservicios"
echo "========================================"
echo "Directorio actual: $(pwd)"
echo

ERROR_COUNT=0
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# Lista de microservicios
SERVICES=("api-gateway" "login-service" "producto-service" "compras-service" "notificaciones-service")

# Iterar sobre cada microservicio
for SERVICE in "${SERVICES[@]}"; do
    echo
    echo "========================================"
    echo "Ejecutando tests de: $SERVICE"
    echo "========================================"
    echo
    
    if [ -d "$SERVICE" ]; then
        cd "$SERVICE"
        
        # Verificar si existe gradlew
        if [ -f "./gradlew" ]; then
            chmod +x ./gradlew
            ./gradlew test --no-daemon
            
            TEST_EXIT_CODE=$?
            
            if [ $TEST_EXIT_CODE -eq 0 ]; then
                echo
                echo "[OK] Tests de $SERVICE completados exitosamente"
                PASSED_TESTS=$((PASSED_TESTS + 1))
            else
                echo
                echo "[ERROR] Tests de $SERVICE fallaron con código de salida: $TEST_EXIT_CODE"
                FAILED_TESTS=$((FAILED_TESTS + 1))
                ERROR_COUNT=$((ERROR_COUNT + 1))
            fi
        else
            echo "[ERROR] gradlew no encontrado en $SERVICE"
            FAILED_TESTS=$((FAILED_TESTS + 1))
            ERROR_COUNT=$((ERROR_COUNT + 1))
        fi
        
        cd ..
    else
        echo "[ADVERTENCIA] Directorio $SERVICE no encontrado, saltando..."
    fi
done

# Resumen final
echo
echo "========================================"
echo "RESUMEN FINAL"
echo "========================================"
echo
echo "Microservicios con tests exitosos: $PASSED_TESTS"
echo "Microservicios con tests fallidos: $FAILED_TESTS"
echo

if [ $ERROR_COUNT -eq 0 ]; then
    echo "[SUCCESS] Todos los tests se ejecutaron correctamente!"
    exit 0
else
    echo "[FAILURE] Algunos tests fallaron. Código de salida: $ERROR_COUNT"
    exit $ERROR_COUNT
fi

