@echo off
setlocal
set "HTML=C:\Users\conte\Documents\PIVA\AI\Claude Structure\Projects\Lightbase App\lightbase.html"

set "B=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%B%" ( start "" "%B%" "%HTML%" & exit /b )
set "B=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%B%" ( start "" "%B%" "%HTML%" & exit /b )
set "B=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%B%" ( start "" "%B%" "%HTML%" & exit /b )
set "B=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%B%" ( start "" "%B%" "%HTML%" & exit /b )
set "B=%ProgramFiles%\Mozilla Firefox\firefox.exe"
if exist "%B%" ( start "" "%B%" "%HTML%" & exit /b )

start "" "%HTML%"
