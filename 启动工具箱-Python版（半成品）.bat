@echo off
cd "%~dp0"
script_pyversion.exe
echo ----------------------------------------------------------
color 07
echo 程序退出了......返回值为%errorlevel%

