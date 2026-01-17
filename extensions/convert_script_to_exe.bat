@echo off
set /p current_directory= < data\current_directory
cd %current_directory%
pyinstaller -F script_pyversion.py -i main_script.ico
copy dist\script_pyversion.exe script_pyversion.exe 
pause