@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ============================================
echo   Push automatico - Lightbase App
echo ============================================
echo.

REM --- verifica che git sia disponibile ---
where git >nul 2>&1
if errorlevel 1 (
  echo [ERRORE] git non e' installato o non e' nel PATH.
  echo Scaricalo da https://git-scm.com/download/win
  echo.
  pause
  exit /b 1
)

REM --- verifica che sia un repository git ---
if not exist ".git" (
  echo [ERRORE] Questa cartella non e' un repository git.
  echo Configura prima con:
  echo    git init
  echo    git remote add origin URL_DEL_TUO_REPO
  echo.
  pause
  exit /b 1
)

REM --- timestamp coerente (indipendente dalle impostazioni locali) ---
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "Get-Date -Format 'yyyy-MM-dd HH:mm'"`) do set "TS=%%i"

REM --- prepara tutte le modifiche ---
git add -A

REM --- se non c'e' nulla da committare, esci ---
git diff --cached --quiet
if not errorlevel 1 (
  echo Nessuna modifica da pushare. Tutto gia' aggiornato.
  echo.
  pause
  exit /b 0
)

echo Commit: "Update !TS!"
git commit -m "Update !TS!"
if errorlevel 1 (
  echo [ERRORE] commit fallito.
  echo.
  pause
  exit /b 1
)

REM --- assicura che il ramo locale si chiami main ---
git branch -M main

echo.
echo Push in corso su main...
git push
if errorlevel 1 (
  echo Upstream non impostato: collego il ramo a origin/main...
  git push -u origin main
  if errorlevel 1 (
    echo.
    echo [ERRORE] push fallito. Controlla il remote e la connessione.
    echo.
    pause
    exit /b 1
  )
)

echo.
echo ============================================
echo   Fatto! Modifiche pushate con successo.
echo ============================================
echo.
pause
