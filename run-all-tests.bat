@echo off
REM Script para ejecutar todos los tests de todos los microservicios
REM Autor: Generado automáticamente
REM Fecha: 2024

setlocal enabledelayedexpansion

REM Cambiar al directorio del script
cd /d "%~dp0"

echo ========================================
echo Ejecutando tests de todos los microservicios
echo ========================================
echo Directorio actual: %CD%
echo.

set ERROR_COUNT=0
set TOTAL_TESTS=0
set PASSED_TESTS=0
set FAILED_TESTS=0

REM Lista de microservicios
set SERVICES=api-gateway login-service producto-service compras-service notificaciones-service

REM Iterar sobre cada microservicio
for %%s in (%SERVICES%) do (
    echo.
    echo ========================================
    echo Ejecutando tests de: %%s
    echo ========================================
    echo.
    
    if exist "%%s" (
        cd %%s
        
        REM Verificar si existe gradlew
        if exist "gradlew.bat" (
            call gradlew.bat test --no-daemon
            set TEST_EXIT_CODE=!errorlevel!
            
            if !TEST_EXIT_CODE! EQU 0 (
                echo.
                echo [OK] Tests de %%s completados exitosamente
                set /a PASSED_TESTS+=1
            ) else (
                echo.
                echo [ERROR] Tests de %%s fallaron con código de salida: !TEST_EXIT_CODE!
                set /a FAILED_TESTS+=1
                set /a ERROR_COUNT+=1
            )
        ) else (
            echo [ERROR] gradlew.bat no encontrado en %%s
            set /a FAILED_TESTS+=1
            set /a ERROR_COUNT+=1
        )
        
        cd ..
    ) else (
        echo [ADVERTENCIA] Directorio %%s no encontrado, saltando...
    )
)

REM Resumen final
echo.
echo ========================================
echo RESUMEN FINAL
echo ========================================
echo.
echo Microservicios con tests exitosos: %PASSED_TESTS%
echo Microservicios con tests fallidos: %FAILED_TESTS%
echo.

if %ERROR_COUNT% EQU 0 (
    echo [SUCCESS] Todos los tests se ejecutaron correctamente!
) else (
    echo [FAILURE] Algunos tests fallaron. Código de salida: %ERROR_COUNT%
)
echo.
echo Presione cualquier tecla para cerrar...
pause >nul
exit /b %ERROR_COUNT%

