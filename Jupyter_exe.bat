@echo off
setlocal EnableExtensions EnableDelayedExpansion


echo ==========================================
echo Initialisation
echo ==========================================
echo La premiere execution peut prendre du temps.

set "FILENAME=launch_jupyter_notebook.bat"
set "CONFIG=%~dp0config.txt"

REM Vérifie si un chemin est déjà sauvegardé
if exist "%CONFIG%" (
    set /p FILEPATH=<"%CONFIG%"
)

REM Vérifie que le fichier existe encore
if defined FILEPATH (
    if exist "!FILEPATH!" (
        echo Chemin sauvegarde trouve :
        echo !FILEPATH!
        goto :launch
    )
)

REM Si aucun chemin valide, on cherche
echo Recherche de %FILENAME%...

for /f "delims=" %%i in ('dir /s /b /a-d C:\%FILENAME% 2^>nul') do (
    set "FILEPATH=%%i"
    goto :save
)

:save
if defined FILEPATH (
    echo !FILEPATH!>"%CONFIG%"
    echo Chemin sauvegarde :
    echo !FILEPATH!
) else (
    echo %FILENAME% introuvable.
    pause
    exit /b
)

:launch
call "!FILEPATH!"

echo.
echo ==========================================
echo Lancement du notebook
echo ==========================================

cd /d "%~dp0"
start jupyter notebook & stop