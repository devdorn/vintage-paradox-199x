@echo off
cd\
cls
echo                       ************ Bitte Diskette einlegen ************
echo                       ************ Beliebige Taste drcken ************
PAUSE >NUL
cd\kasse1
copy a:\d-mc-kr 
run kas0762  >NUL
run kas076B2 >NUL
del d-mc-fb3.dat >NUL
copy d-mc-fb4.dat d-mc-fb4 >NUL
run kas0772 >NUL
del d-mc-fb4.dat >NUL
del d-mc-fb4  >NUL
copy d-mc-fkr.dat d-mc-fib.dat >NUL
del d-mc-fkr.dat
copy d-mc-fib.dat a:\
cd\
cls
