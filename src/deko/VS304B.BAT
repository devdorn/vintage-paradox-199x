@echo off
cls
echo.
echo Bitte formatierte Diskette in Laufwerk "A" einlegen
echo Danach ein beliebige Taste bet„tigen !!!!!!!!!!
echo.
pause > nul
copy f:\bvvvsp2\d-mc-kr a:
echo.
echo Bitte jetzt die Kredit-Save-Diskette einlegen
echo und dann wieder eine Taste bet„tigen
pause > NUL
copy f:\bvvvsp2\d-mc-kr b:
del f:\bvvvsp2\f60*.*
