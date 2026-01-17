@echo off
color F7
:loop
mode con cols=8191 lines=8191
timeout /nobreak 1 > nul
start /max extensions\genshin.bat
timeout /nobreak 1 >nul
exit
goto loop