REM @echo off
cls
f:
cd\EDV\MONAT\SKONTO

del Skokun1.txt
del Skokun3.txt
del Skokun7.txt

del Skolif1.txt
del Skolif3.txt
del Skolif7.txt

del Skokun.txt
del Skolif.txt

copy a:\Skokun1.txt
copy a:\Skokun3.txt
copy a:\Skokun7.txt

copy a:\Skolif1.txt
copy a:\Skolif3.txt
copy a:\Skolif7.txt


type skokun1.txt >> skokun.txt
type skokun3.txt >> skokun.txt
type skokun7.txt >> skokun.txt

type skolif1.txt >> skolif.txt
type skolif3.txt >> skolif.txt
type skolif7.txt >> skolif.txt