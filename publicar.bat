@echo off
chcp 65001 >nul
title Publicar MC Pet Delivery

echo ==========================================
echo    ATUALIZANDO SITE - MC PET DELIVERY
echo ==========================================
echo.

for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD') do set BRANCH=%%b
echo Branch atual: %BRANCH%
echo.

git add .
git diff --cached --quiet
if %errorlevel%==0 (
    echo Nenhuma alteracao nova encontrada para enviar.
    echo Lembre de salvar no VS Code com Ctrl+S antes de clicar aqui!
    echo.
    pause
    exit /b
)

git commit -m "Atualizacao site %date% %time%"
if errorlevel 1 (
    echo.
    echo [ERRO] Falha ao criar o commit. Veja a mensagem acima.
    pause
    exit /b
)

echo Enviando para o GitHub (branch %BRANCH%)...
git push -u origin HEAD
if errorlevel 1 (
    echo.
    echo [ERRO] Falha ao enviar para o GitHub. Veja a mensagem acima.
    pause
    exit /b
)

echo.
echo ==========================================
echo   SUCESSO! ENVIADO PARA GITHUB/CLOUDFLARE
echo   Aguarde ~30 segundos para o site atualizar.
echo ==========================================
pause
