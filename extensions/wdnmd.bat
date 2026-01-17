@echo off
setlocal enabledelayedexpansion
echo -------------------------------唯独你没懂-------------------------------
echo 这个脚本会在字符"wdnmd"中随机排列5个循环执行，直到生成的字符就是wdnmd
set times=0
:loop
for /f "usebackq delims=" %%i in (`helper random_string_generator 5 wdnmd`) do set output=%%i
busybox sleep 1
set /a times+=1
echo 第!times!次：[!output!]
if "!output!"=="wdnmd" goto end
goto loop
:end
echo -------------------------------wdnmd！！-------------------------------
echo 在第!times!次，你终于凑出了wdnmd！！！
cecho {\u0007}
busybox sleep 1
cecho {\u0007}
busybox sleep 1
cecho {\u0007}
busybox sleep 1
pause