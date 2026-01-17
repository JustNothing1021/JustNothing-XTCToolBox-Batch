@echo off 
title 真的啥也不是啊的工具箱-拓展：一键安装所有应用
echo ----------------------------一键安装所有应用-----------------------------
setlocal enabledelayedexpansion
if exist data\current_directory (
	set /p current_directory= < data\current_directory
	echo 此次为窗口外启动，校正当前路径：!current_directory! 
	cd !current_directory!
)
set num=0
set done=0
set executed=0
echo.
set input=%cd%
set /p input=请输入要安装的apk的文件夹路径：
echo.
echo 检测[%input%]文件夹中的apk......
echo.
echo 列表（展示全部路径）：
echo -------------------------------------------------------------------------
busybox sleep 1
for %%i in (%input%\*.apk) do set /a num+=1 & echo !num!.%%i & busybox sleep 0.01
if "!num!"=="0" (echo （空）)
echo -------------------------------------------------------------------------
echo.
echo 共计%num%个apk
echo.
echo 开始安装......
echo.
echo 注：安装进度的数字所代表的为（成功/执行/总计）
for %%i in (%input%\*.apk) do (
	set /a executed+=1
	echo.
	echo              			输出
	echo -------------------------------------------------------------------------
	echo 安装[%%i]......
	echo.
	set output=Failure
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo 开始安装......
	adb install -g %%i > extensions\data\install-all_apk\install_result.txt 
	for /f "usebackq skip=1 delims=" %%i in (extensions\data\install-all_apk\install_result.txt) do set output=%%i
	del extensions\data\install-all_apk\install_result.txt
	echo.
	if "!output!"=="Success" (
		set /a done+=1
		echo 安装完成！（!done!/!executed!/!num!）
	) else (
		echo 安装失败！（!done!/!executed!/!num!）
	)
	echo -------------------------------------------------------------------------
)
echo 完成！
pause > nul
exit