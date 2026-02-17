@echo off
copy \kasse1\d-mc-pr1 \kasse1\d-mc-pr1.sav
copy \kasse1\d-mc-pr1 a:\d-mc-pr
copy \kasse1\d-mc-fib.dat a:\*.*
copy \kasse1\d-mc-fib.dat c:\save\*.*
del \kasse1\d-mc-fib.dat
copy \kasse1\v40*.* a:\*.*
kas16
copy \kasse1\d-kasbel a:\d-kasbel
copy \kasse1\logbuch.dat a:\logbuch.dat
copy \marx\usage.log a:\
kas17
del \kasse1\d-kasbel
cls
echo *********************************************************
echo * Aus GrÅnden der Sicherheit und Daten-IntegritÑt wird  *
echo * bei jedem Tagesabschluss eine vollstÑndige Reorgani-  *
echo * sation der Artikel-Datei durchgefÅhrt. Diese dauert   *
echo * je nach Zahl der Artikel ca. 2 - 5 Minuten            *
echo *********************************************************
rebuild v30.dat /v
rebuild c:\kasse1\d-stamm1
rebuild c:\kasse1\v40.dat /v
rebuild c:\bvv01p2\vslca.dat
