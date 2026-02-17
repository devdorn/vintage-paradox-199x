@echo off
cls
f:
cd\SICHERUNG
echo                    DEKODAT
cd\SICHERUNG\DEKODAT
xcopy g:\dekodat\*.* /s/e

echo                    PDOXDATA
cd\SICHERUNG\PDOXDATA
xcopy g:\PDOXDATA\*.* /s/e

echo                    PDOXWIN
cd\SICHERUNG\PDOXWIN
xcopy g:\PDOXWIN\*.* /s/e

echo                    WAWI
cd\SICHERUNG\WAWI
xcopy g:\WAWI\*.* /s/e

echo                    SYSTEM
cd\SICHERUNG\SYSTEM
xcopy g:\SYSTEM\autoexec.*

echo                    UPDATE BEENDET
exit

