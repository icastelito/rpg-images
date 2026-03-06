@echo off
REM Script de Auto-commit e Push com rastreamento automático

setlocal enabledelayedexpansion

REM Extrai data no formato DD/MM/YYYY e converte para YYYY-MM-DD
for /f "tokens=1-3 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%b-%%a)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a:%%b)


set commit_message=Auto-commit [%mydate% %mytime%]

echo.
echo GIT AUTO-COMMIT E PUSH
echo Data/Hora: %mydate% %mytime%
echo.
echo Executando: git add .
echo.


echo Adicionando arquivos ao stage...
git add .
if errorlevel 1 (
    echo [ERRO] Falha ao executar 'git add .'
    pause
    exit /b 1
)

git commit -m "%commit_message%"
echo Mensagem de commit: "%commit_message%"
if errorlevel 1 (
    echo [ERRO] Falha ao executar 'git commit'
    pause
    exit /b 1
)

echo.
echo Executando: git push
echo.
git push
if errorlevel 1 (
    echo [AVISO] Falha ao executar 'git push'. Verifique sua conexão.
    pause
    exit /b 1
)

echo.
echo SUCCESS! Commit e push realizados!
echo.
pause
