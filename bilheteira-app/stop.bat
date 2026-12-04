@echo off
echo A parar os servidores da Bilheteira...
taskkill /FI "WINDOWTITLE eq Bilheteira Backend Dev" /T /F >nul 2>&1
taskkill /FI "WINDOWTITLE eq Bilheteira Frontend Dev" /T /F >nul 2>&1
echo Pedido concluido. Se os servidores ja estavam parados, nao e necessario fazer nada.
pause
