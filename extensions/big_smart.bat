@echo off
title big_smart
setlocal enabledelayedexpansion
:loop
set /p a=请输入数字(1-2147483647):
set /p b=请输入数字(1-2147483647):
echo 按任意键运算......
pause > nul
set /a c=a+b & echo !c! & echo "the answer was error"
timeout 1 > nul
set /a d=c+1 & echo !d! & echo "the answer was right"
pause > nul
set /p g=请选择(1为继续运算，0为退出):
if %g% == 1 (goto loop) else exit