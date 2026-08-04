@echo off
title Marco Windows Optimizer v1.0
color 0B
mode con: cols=90 lines=30

:menu
cls
echo ===============================================================
echo               MARCO WINDOWS OPTIMIZER v1.0
echo ===============================================================
echo.
echo [1] Informacoes do Sistema
echo [2] Limpar Arquivos Temporarios
echo [3] Limpar Cache DNS
echo [4] Verificar Arquivos do Windows (SFC)
echo [5] Reparar Windows (DISM)
echo [6] Verificar Disco (CHKDSK Scan)
echo [7] Reiniciar Explorer
echo [8] Abrir Limpeza de Disco
echo [9] Abrir Gerenciador de Dispositivos
echo [10] Abrir Monitor de Recursos
echo [11] Abrir Gerenciador de Tarefas
echo [12] Abrir Configuracoes de Energia
echo [13] Relatorio do Sistema
echo [0] Sair
echo.
set /p op=Escolha uma opcao:

if "%op%"=="1" goto info
if "%op%"=="2" goto temp
if "%op%"=="3" goto dns
if "%op%"=="4" goto sfc
if "%op%"=="5" goto dism
if "%op%"=="6" goto disk
if "%op%"=="7" goto explorer
if "%op%"=="8" goto cleanmgr
if "%op%"=="9" goto devmgmt
if "%op%"=="10" goto resmon
if "%op%"=="11" goto taskmgr
if "%op%"=="12" goto power
if "%op%"=="13" goto report
if "%op%"=="0" exit

goto menu

:info
cls
systeminfo
pause
goto menu

:temp
cls
echo Limpando arquivos temporarios...
del /f /s /q "%temp%\*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1

del /f /s /q "C:\Windows\Temp\*" >nul 2>&1

echo Concluido.
pause
goto menu

:dns
cls
ipconfig /flushdns
pause
goto menu

:sfc
cls
echo Executando SFC...
sfc /scannow
pause
goto menu

:dism
cls
echo Executando DISM...
DISM /Online /Cleanup-Image /RestoreHealth
pause
goto menu

:disk
cls
chkdsk /scan
pause
goto menu

:explorer
cls
taskkill /f /im explorer.exe
start explorer.exe
echo Explorer reiniciado.
pause
goto menu

:cleanmgr
cleanmgr
goto menu

:devmgmt
devmgmt.msc
goto menu

:resmon
resmon
goto menu

:taskmgr
taskmgr
goto menu

:power
powercfg.cpl
goto menu

:report
cls
echo Gerando relatorio...
systeminfo > "%USERPROFILE%\Desktop\Relatorio_PC.txt"
echo Relatorio salvo na Area de Trabalho.
pause
goto menu