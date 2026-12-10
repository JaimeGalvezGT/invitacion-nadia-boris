@echo off
setlocal
cd /d "%~dp0"
set "URL=http://127.0.0.1:8765/?id=146991-3F0D6D14354043CB"

where py >nul 2>nul
if %errorlevel%==0 goto use_py
where python >nul 2>nul
if %errorlevel%==0 goto use_python

echo No se encontro Python 3 en esta computadora.
echo Puedes abrir esta carpeta en Visual Studio / VS Code con la extension Live Server.
pause
exit /b 1

:use_py
start "Servidor Invitacion" /min cmd /k "cd /d ""%~dp0"" && py -m http.server 8765 --bind 127.0.0.1"
goto open_page

:use_python
start "Servidor Invitacion" /min cmd /k "cd /d ""%~dp0"" && python -m http.server 8765 --bind 127.0.0.1"

:open_page
timeout /t 2 /nobreak >nul
start "" "%URL%"
echo.
echo La invitacion se esta abriendo en %URL%
echo Para detener el servidor, cierra la ventana "Servidor Invitacion".
timeout /t 3 >nul
endlocal
