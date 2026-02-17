@echo off
if exist c:\kasse1\b goto ende7
if exist c:\kasse1\c goto ende7
if exist c:\kasse1\d goto ende7
if exist c:\kasse1\e goto ende7
if exist c:\kasse1\f goto ende7
if exist c:\kasse1\g goto ende7
if exist c:\kasse1\h goto ende7
copy d-stamm1 d-stamm1.sav
copy d-stamm1.idx d-stamm1.isa
cls
rebuild c:\kasse1\d-stamm1
kas065
kas020

run kas076
run kas076B
del d-mc-fb1.dat
run kas077
del d-mc-fb2.dat

twistlpt 1-2
ez/17
cls
copy stdprot.dat lpt1:
twistlpt 2-1
rem = naechste besser in kas100 !    ok !!
rem kas022
cls
ben play ]JECECEC
cls
ben message Bitte~nach~dem~Sundenprotokoll einmal~Form-Feed am~Drucker~eingeben~!
cd\kasse1
ren a b
goto durch
:ende7
cls
ben play ]JECECEC
cls
ben message Diese~Prozedur~haben~Sie doch~gerade~schon~durchgefÅhrt!
:durch
