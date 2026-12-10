@echo off
rem ---------------------------------------------------------------
rem  Ouvre le mockup du sac dans le navigateur par defaut.
rem  Placer ce fichier .bat dans le meme dossier que la page .html.
rem ---------------------------------------------------------------
setlocal
set "HERE=%~dp0"
set "PAGE=%HERE%mockup-sac-kraft.html"

if exist "%PAGE%" goto open

rem Si la page a ete renommee, on cherche un seul fichier .html a cote
set "COUNT=0"
for %%F in ("%HERE%*.html") do (
  set "PAGE=%%~fF"
  set /a COUNT+=1
)
if "%COUNT%"=="1" goto open

echo.
echo   La page du mockup n'a pas ete trouvee a cote de ce fichier.
echo.
echo   Mettez "Lancer-le-mockup.bat" et "mockup-sac-kraft.html"
echo   dans le meme dossier, puis double-cliquez a nouveau.
echo.
pause
exit /b 1

:open
start "" "%PAGE%"
exit /b 0
