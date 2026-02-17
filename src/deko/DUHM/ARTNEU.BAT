@echo off
cd\kasse1
cls
echo ***************************************************************
echo * ACHTUNG: Diese Prozedur lÑuft je nach Artikel-Anzahl cirka  *
echo * 5 - 10 Minuten. Sie werden jeweils Åber den Ablauf          *
echo * informiert. Sollten Sie eine Fehlermeldung sehen, rufen Sie *
echo * bitte sofort in Ihrer Zentrale an !                         *
echo ***************************************************************
pause
cls
echo ****************************************************
echo * Im Moment lÑuft die Artikel-Reorgansiation v o r *
echo * dem Einspielen der neuen Artikel!                *
echo ****************************************************
rebuild v30.dat /v
cls
echo ****************************************************
echo * Im Moment lÑuft das Sichern der "alten" Artikel  *
echo ****************************************************
copy v30*.* \save\*.*
cls
echo ****************************************************
echo * Im Moment lÑuft die öberprÅfung der Diskette mit *
echo * den neuen Artikeln im Laufwerk A:\               *
echo * Sollte diese Diskette nicht einwandfrei sein,    *
echo * brechen Sie die Prozedur ab! Fordern Sie         *
echo * dann umgehend eine neue Artikel-Diskette an !    *
echo ****************************************************
chkdsk a:    
pause
dir a:\|more
pause
cls
ben echo   ~
ben echo   ~
ben echo   2. Wenn Diskette defekt, bitte 2 wÑhlen !
ben echo   1. Wenn Artikel-Diskette ok, bitte 1 wÑhlen !
ben echo   ~
ben echo   Bitte wÑhlen Sie:
ben ask 12
if errorlevel 2 if not errorlevel 3 goto ende1
if errorlevel 1 if not errorlevel 2 goto weiter
:weiter
echo ****************************************************
echo * Im Moment lÑuft das Kopieren der neuen Artikel   *
echo * von der Diskette auf die Kassen-Festplatte       *
echo ****************************************************
copy a:\d-pr-mc.zip c:\kasse1\*.*
cls
echo ****************************************************
echo * Im Moment lÑuft die öberprÅfung der gesamten     *
echo * Kassen-Festplatte v o r dem Artikel-Update !     *
echo * Sollte Ihre Kassen-Festplatte nicht einwandfrei  *
echo * sein, bricht die Prozedur automatisch ab. Rufen  *
echo * Sie dann sofort in Ihrer Zentrale an !           *
echo ****************************************************
chkdsk c:
pause
cls
ben echo   ~
ben echo   ~
ben echo   2. Wenn Festplatte defekt, bitte 2 wÑhlen !
ben echo   1. Wenn Festplatte ok, bitte 1 wÑhlen !
ben echo   ~
ben echo   Bitte wÑhlen Sie:
ben ask 12
if errorlevel 2 if not errorlevel 3 goto ende2
if errorlevel 1 if not errorlevel 2 goto weiter2
:weiter2
twistlpt 1-2
pkunzip d-pr-mc.zip
del d-pr-mc.zip
cls
ks915v
twistlpt 2-1
cls
echo ****************************************************
echo * Im Moment lÑuft die Artikel-Reorgansiation nach  *
echo * dem Verarbeiten der neuen Artikel!         ====  *
echo ****************************************************
rebuild v30.dat /v
goto fertiga
:ende1
echo ***************************************
echo * Diese Diskette ist fehlerhaft !     *
echo * Artikel einspielen abgebrochen !    *
echo * Bitte sofort Ihre Zentrale anrufen  *
echo ***************************************
pause
goto fertig
:ende2
echo ***************************************
echo * Ihre Festplatte ist fehlerhaft !    *
echo * Artikel einspielen abgebrochen !    *
echo * Bitte sofort Ihre Zentrale anrufen  *
echo ***************************************
pause
goto fertig
:fertiga
copy c:\kasse1\d-pr-mc c:\save\*.*
del c:\kasse1\d-pr-mc
:fertig
