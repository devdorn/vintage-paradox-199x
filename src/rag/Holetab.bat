@echo off
f:
cd\edv\system
del tab.txt
ftp -v  -s:\edv\system\tab
copy tab.prot tab.txt
del tab.prot
