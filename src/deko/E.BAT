@echo off
cd\invensav
if not exist d-inv.0%1 goto fehler
goto weiter
:weiter
edit d-inv.0%1
goto end
:fehler
CLS
echo.
echo.
echo.
echo               *********** GIBT ES (NOCH) NICHT !!! ***********
pause >NUL
goto end
:end
cd\invensav
cls
dir
