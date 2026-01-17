@echo off
setlocal enabledelayedexpansion
set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k
echo [!date_time!]
pause