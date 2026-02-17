@ECHO OFF
cls
CD\
md %1 
cls
if "%1"=="" goto fehler
:weiter
cls
CD\INVENSAV
COPY D-INV.* C:\%1 >nul
cls
dir \%1\d-inv.* /b >s.txt
echo [5m****************************************************
echo [0m
echo Die Dateien: 
echo ------------
rem echo.
type s.txt                          
echo.
echo sind in c:\%1 gesichert !!!     
echo [0m            
echo [5m****************************************************
echo [0m
c:\nc\tm
echo.
echo.
del s.txt
goto ende
:fehler
echo.
echo.
echo.
echo              ***** Die Syntax lautet : S [MARKTNAME] *****                          
echo.
goto ende
:ende

