@echo off
f:
cd\edv\monat
md savkost%1
cd\edv\monat\kostenx
xcopy *.* f:\edv\monat\savkost%1
