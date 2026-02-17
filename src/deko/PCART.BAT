@echo off
rem                ***** Artikel einspielen f〉 Inventur *****
rem                    ***** PC-Version (kl. V30.*) *****
rem         
cls
cd\
echo. 
echo.
echo               WIEVIELE DISKETTEN SOLLEN EINGESPIELT WERDEN ?
echo.
echo              Bitte w�hlen Sie: 1,2,3,4.....      X = Abbruch
echo.
echo.               
ben ask 1234x
if errorlevel 5 if not errorlevel 6 goto fehler
if errorlevel 4 if not errorlevel 5 goto 4
if errorlevel 3 if not errorlevel 4 goto 3
if errorlevel 2 if not errorlevel 3 goto 2
if errorlevel 1 if not errorlevel 2 goto 1
:1
 cls
 echo                   ***** Eine Diskette *****
 echo.
 echo                Bitte legen Sie die Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 copy b:\d-pr-mc c:\kasse1\d-pr-mc
 cls
 goto einspielen
:2
 cls
 echo                   ***** Zwei Disketten *****
 echo.
 echo                Bitte legen Sie die 1. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 1 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\1 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 2. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 2 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\2 >NUL
 cd\kasse1
 copy 1+2 d-pr-mc >NUL
 cd\
 goto einspielen
 :3
 cls
 echo                   ***** Drei Disketten *****
 echo.
 echo                Bitte legen Sie die 1. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 1 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\1 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 2. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 2 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\2 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 3. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 3 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\3 >NUL
 cd\kasse1
 copy 1+2+3 d-pr-mc >NUL
 cd\
 goto einspielen
 :4
 cls
 echo                   ***** Vier Disketten *****
 echo.
 echo                Bitte legen Sie die 1. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 1 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\1 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 2. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 2 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\2 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 3. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 3 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\3 >NUL
 cls
 echo.
 echo.
 echo                Bitte legen Sie die 4. Diskette ein
 echo.              
 echo                Bitte eine Taste dr…ken um fortzusetzen !!!
 pause >NUL
 cls
 echo.
 echo                   **** Diskette 4 wird kopiert ****
 copy b:\d-pr-mc c:\kasse1\4 >NUL
 cd\kasse1
 copy 1+2+3+4 d-pr-mc >NUL
 cd\
 goto einspielen
 :einspielen
 cd\
 cls
 echo.
 echo.
 echo                   **** Die Artikel werden nun eingespielt ****
 cd\kasse1
 copy c:\kasse1\d-pr-mc c:\bvvvsp2\k312.dat >NUL
 c:\kasse1\ks915v
 cls
 del c:\bvvvsp2\k312.dat
 echo                      ****     EINEN MOMENT BITTE     ****
 echo.
 copy c:\kasse1\v30.dat c:\bvvvsp2 >NUL
 copy c:\kasse1\v30.idx c:\bvvvsp2 >NUL
 del c:\kasse1\v30.*
 cls
 del c:\kasse1\1
 cls
 del c:\kasse1\2
 cls
 del c:\kasse1\3
 cls
 del c:\kasse1\4
 cls
 echo.
 echo.
 echo                   Die Artikel sind jetzt eingespielt, 
 echo                   m把hten Sie die V30.* ins Verzeichnis
 echo                   C:\INV_SAVE gesichert haben (j/n) ?
 ben ask jn
 if errorlevel 2 if not errorlevel 3 goto nosave
 if errorlevel 1 if not errorlevel 2 goto save
:save
 cls
 cd\
 echo                **** Die Datei(en) v30.* werden gesichert ****
 echo.
 echo                       **** Bitte Taste dr…ken ****
 echo               **** Zum abbrechen bitte STRG+C dr…ken !!! ****
 pause >NUL
 cls
 echo.
 echo                      **** SICHERUNG BEGINNT !!! ****
 copy c:\bvvvsp2\v30.dat c:\INV_SAVE >NUL
 copy c:\bvvvsp2\v30.idx c:\INV_SAVE >NUL
 cls
 echo                      **** SICHERUNG BEENDET !!! ****
 echo.
 echo.
 goto ende
:nosave
 cls
 echo                   ***** Ein anderes Mal vieleicht *****     
 echo                          ***** TSCH售S !!! *****
 echo.
 echo.
 cd\
 goto ende
:fehler
 cls
 echo.
 echo.
 echo.
 echo. 
 echo               ES WURDE KEINE DER ANGEGEBENEN ZAHLEN GEW皐LT !!!   
 echo                           ***** ABRUCH !!! *****
 echo.
 echo.
 echo.
:ende
 echo.
 echo.

