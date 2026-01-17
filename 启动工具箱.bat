@echo off
echo 真的啥也不是啊的工具箱-脚本启动器 V1.0
setlocal enabledelayedexpansion
cd /d "%~dp0"
set windowtitle=真的啥也不是啊的工具箱-启动预热：PID校验%random%
title %windowtitle%
set prepare_start_PID=未知N
::你猜猜为什么我要在这里加一个N（和脚本里的不一样呢）
set line=0
for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq cmd.exe" /fi "windowtitle eq %windowtitle%" /nh`) do set prepare_start_PID=%%i 
set prepare_start_PID=%prepare_start_PID:~0,-1%
if "%prepare_start_PID%"=="没有运行的任务匹配指定标准。" (
	for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq cmd.exe" /fi "windowtitle eq 管理员:  %windowtitle%" /nh`) do set prepare_start_PID=%%i 
	if "!prepare_start_PID!"=="没有运行的任务匹配指定标准。" (
		set prepare_start_PID=未知
)
)
title 真的啥也不是啊的工具箱-启动预热
echo.
echo 启动前准备中......
echo 当前窗口的PID：%prepare_start_PID%
if "%prepare_start_PID%"=="未知" (
	echo PID获取失败，返回值：%errorlevel%
)
echo 同步预读取文件和变量......
echo 查找first_start_sign.....
if exist data\defaultsettings\first_start_sign (
	echo 已查找到，预修改options.ini以同步二者......
	for /f "usebackq delims=" %%i in (options.ini) do (
		set option=%%i
		for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
		if "!option!"=="general.firststart=false" (
			echo general.firststart=true >> options_reducted.ini
		) else (
			echo !option! >> options_reducted.ini
		)
	)
	rename options.ini options_last.ini
	rename options_reducted.ini options.ini
	del options_last.ini
) else (
	echo 未查找到......
)
echo 查看options.ini......
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i 
	for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set prop=%%i & set value=%%j
	for /f "usebackq tokens=1-2 delims='.'" %%i in (`echo !prop!`) do set prop_label=%%i & set prop=%%j
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop!`) do set prop=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !value!`) do set value=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop_label!`) do set prop_label=%%i
	set !prop!=!value!
	)
)
if not "!startwithadmin!"=="true" goto 跳过获取管理员
if not "%1"=="::" echo 当前startwithadmin为true，尝试获取管理员权限......
net session >nul 2>&1 || %1 mshta vbscript:CreateObject("Shell.Application").ShellExecute("cmd.exe","/c %~s0 ::","","runas",1)(window.close)&&exit	
for /f "usebackq delims=" %%i in (`net session`) do echo 获取管理员权限成功！& busybox sleep 0.5 & goto 跳过获取管理员
echo 管理员获取失败......
:跳过获取管理员
if "%firststart%"=="true" (
	echo 查找到firststart为true，将添加first_start_sign......
	echo true > data\defaultsettings\first_start_sign
) else (
	echo 未查找到......
)
if "%preloadtips%"=="true" (
	echo 查找到preloadtips为true，将添加pre-load_tip_text_sign......（有了也无所谓）
	echo true > data\defaultsettings\pre-load_tip_text_sign 
) else (
	echo 未查找到，将会删除pre-load_tip_text_sign......
	if exist data\defaultsettings\pre-load_tip_text_sign del  data\defaultsettings\pre-load_tip_text_sign 
)
if "%logging%"=="true" (
	echo 查找到logging为true，将添加logging_sign......（有了也无所谓）
	echo true > data\defaultsettings\logging\logging_sign 
) else (
	echo 未查找到，将会删除logging_sign......
	if exist data\defaultsettings\logging\logging_sign del data\defaultsettings\logging\logging_sign 
)
echo 完成！（1/2）
echo.
echo 启动adb服务......
adb kill-server
adb start-server
set adb_server_PID=未知M
::你猜猜为什么我要在这里加一个M（和上面的也不一样呢）
for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq adb.exe" /nh`) do set adb_server_PID=%%i 
set adb_server_PID=%adb_server_PID:~0,-1%
if "%adb_server_PID%"=="没有运行的任务匹配指定标准。" (
	set  adb_server_PID=未知
)
echo adb服务PID：%adb_server_PID%
if "%adb_server_PID%"=="未知" (
	echo PID获取失败，返回值：%errorlevel%
)
echo 完成！（2/2）
busybox sleep 0.2
script_batversion.bat true %prepare_start_PID% %adb_server_PID% %furtherstartinformation% %startwithadmin%