@echo off
:: Verificar y solicitar permisos de Administrador automáticamente
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Solicitando permisos de Administrador...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

title Reparacion Automatica de Windows

echo ==========================================
echo [1/3] Ejecutando DISM...
echo ==========================================
dism /online /cleanup-image /restorehealth

echo.
echo ==========================================
echo [2/3] Ejecutando SFC...
echo ==========================================
sfc /scannow

echo.
echo ==========================================
echo [3/3] Programando CHKDSK en unidad C:
echo ==========================================
:: El comando "echo S |" responde automaticamente "S" a la pregunta de CHKDSK
echo S | chkdsk c: /f /r

echo.
echo ==========================================
echo Proceso completado. Reiniciando el equipo...
echo ==========================================
:: Reinicia el sistema automáticamente en 10 segundos
shutdown /r /t 10 /c "Reinicio automatico tras mantenimiento de Windows"

exit
