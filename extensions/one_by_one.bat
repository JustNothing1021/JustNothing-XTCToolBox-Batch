@echo off
setlocal enabledelayedexpansion
set a=0
set /p a=«Î ‰»Î ˝£∫
:loop
set /a b=a+2147483647 & echo !a!
set /a a=b-2147483647 & echo !b!
goto loop