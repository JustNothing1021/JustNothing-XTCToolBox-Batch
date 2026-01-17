@echo off
title echo
setlocal enabledelayedexpansion
set a=1 & echo !a!
echo ------------------------
pause
:loop
set /a b=a+1 & echo !b!
set /a a=b+1 & echo !a!
goto loop