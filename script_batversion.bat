@echo off
::哇你竟然在看这个欸（虽然我也不知道你为什么要看）
:读取options.ini
cls
title 真的啥也不是啊的工具箱-正在启动
setlocal enabledelayedexpansion
if exist data\defaultsettings\logging\logging_sign (
	set logging=true
	set /p log_number= < data\defaultsettings\logging\log_name.txt
	set /p log_level= < data\defaultsettings\logging\logging_level.txt
)
set /p started_times= < data\defaultsettings\started_times.txt
set /a started_times+=1 
echo !started_times!> data\defaultsettings\started_times.txt
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set date_month_nospace=%date:~5,2%
if %date_month_nospace:~0,1%==0 set date_month_nospace=%date_month_nospace:~1,1%
set  date_day_nospace=%date:~8,2%
if %date_day_nospace:~0,1% == 0 set date_day_nospace=%date_day_nospace:~1,1%
if %date_day_nospace:~0,1%==0 set date_month_nospace=%date_day_nospace:~1,1%
set time_hour_nospace=%time:~0,2%
if "%save_date_month:~0,1%"==" " (
	set save_date_month=0%save_date_month:~1,1%
)
if "%save_date_day:~0,1%"==" " (
	set save_date_month=0%save_date_day:~1,1%
)
if "%save_time_hour:~0,1%"==" " (
	set save_time_hour=0%save_time_hour:~1,1%
)
if "%log_number%"=="[default]" (
	set log_number=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
set prepare_start_PID=未知
set adb_server_PID=未知
set not_raw_start=%1
set prepare_start_PID=%2
set adb_server_PID=%3
set furtherstartinformation=%4
chcp 936
if "!adb_server_PID!"=="" (
	set adb_server_PID=未知
)
if "!prepare_start_PID!"=="" (
	set prepare_start_PID=未知
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 没什么事，就是占用一下文件而已，本次启动将会记录日志。
)
if "%1"=="true" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 从被启动附带的前三个参数（%1，%2，%3）中分别获取启动预热窗口和adb服务的PID：[!prepare_start_PID!]，[!adb_server_PID!]。
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 将被启动附带的第四个参数（%4）设置为详细启动信息变量：[!furtherstartinformation!]。
	)
)
if not "%1"=="true" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 用户貌似是直接通过双击打开这个脚本的，部分数据和sign的更新将会推迟。
	)
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 工具箱，启动！
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;41;37m变量延迟 已开启.\033[0m\n"
)
if "%logging%"=="true" (
		
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 变量延迟已经开启。
)
:读取options.ini
if "%logging%"=="true" (
		
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 准备预读取文件......
)
set preloadtips=false
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 变量preloadtips（预读取提示文件）设置为[%preloadtips%]。
)
set loadedtips=false
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 变量loadedtips（已读取提示文件）设置为[%loadedtips%]。
)
if exist data\defaultsettings_batversion\pre-load_tip_text_sign (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% pre-load_tip_text_sign存在，将会预读取提示文件
	)
	set preloadtips=true
	if "%logging%"=="true" (
		call log.bat 0 log_%log_number%.log  %log_level% script_batversion.bat 未知 %logging% 变量preloadtips（预读取提示文件）设置为[!preloadtips!]。
	)
	set loadedtips=true
	if "%logging%"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 变量loadedtips（已读取提示文件）设置为[!loadedtips!]。
	)
	if "!debugmode!"=="true" (
		%%i%%j%%k
		busybox printf "\033[1;43;37m读取到pre-load_tip_text_sign，preloadtips设置为[%%s] . \033[0m\n" "%preloadtips%"
	)
)
set start_hour=%time:~0,2%
set start_min=%time:~3,2%
set start_sec=%time:~6,5%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37m设置启动时间为 [%%s] .\033[0m\n" "%start_hour%:%start_min%:%start_sec%" 
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 预读取完毕，设置正式启动时间为[%start_hour%:%start_min%:%start_sec%]。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  同步当前路径至文件extensions\data\current_directory......
)
set start_output={\n}
set start_output=%start_output%	同步路径......{\n}
if  "!showstartcompletedpercent!"=="true" (
	if "!logging!"=="true" (
		
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  更新启动动画：阶段-同步路径，进度-0.0，方块数量-0
	)
	cls
	echo 		启动进度
	echo ------------------------------------------
	echo.
	echo ------------------------------------------
	echo 启动阶段：同步路径
	echo 启动进度：0.0%%%
	if !furtherstartinformation! == true cecho 输出：%start_output%
) else (
	echo 同步路径......
)
echo %cd% > extensions\data\current_directory
if "%logging%"=="true" (
	if %errorlevel% GEQ 1 call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  同步失败（第一项），返回值为[%errorlevel%]。
)
echo %cd% > modules\__workspace__
if "%logging%"=="true" (
	
	if %errorlevel% GEQ 1 call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  同步失败（第二项），返回值为[%errorlevel%]。
)
set start_output=%start_output%	预设变量......{\n}
if  "!showstartcompletedpercent!"=="true" (
	if "!logging!"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  更新动画：阶段-预设变量，进度-0.2，方块数量-0
	)
	cls
	echo 		启动进度
	echo ------------------------------------------
	echo.
	echo ------------------------------------------
	echo 启动阶段：预设变量
	echo 启动进度：0.2%%%
	if !furtherstartinformation! == true cecho 输出：%start_output%
) else (
	echo 预设变量......
)
if exist data\defaultsettings_batversion\first_start_sign (
	set firststart=true
	if "%logging%"=="true" (
			
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% first_start_sign存在，此次为首次启动，设置firststart为[%firststart%]。
	)
	if "!debugmode!"=="true" (
		busybox printf "\033[1;43;37m读取到first_start_sign，firststart设置为[%%s] . \033[0m\n" "%firststart%"
	)
)
if exist data\defaultsettings_batversion\show_loaded_percent_sign (
	set showstartcompletedpercent=true
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% show_loaded_percent_sign存在，将展示加载动画，设置showstartcompletedpercent为[%showstartcompletedpercent%]。
	)
	if "!debugmode!"=="true" (
		busybox printf "\033[1;43;37m读取到show_loaded_percent_sign，showstartcompletedpercent设置为[%%s] . \033[0m\n" "%showstartcompletedpercent%"
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37m重置numberofprop，numberofcontent，completed为0 .\033[0m\n"
)
set numberofprop=0
set numberofcontent=0
set completed=0
set a_little_tipmain_1=其实这些选项只需要输入数字回车就行
set a_little_tipmain_2=在主界面输入某些特殊内容可能触发彩蛋（比如开发者的生日）
set a_little_tipmain_3=功能号代码的格式为主功能号-次功能号-...，依此类推
set a_little_tipmain_4=用功能7-10-2关闭日志能提升速度，但建议打开（我可以修bug，日志在data\log里面）
set a_little_tipmain_5=真的啥也不是啊是个fvv（说实话在你知道吗里也提到过）
set numberoftips=5
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 重置变量numberofprop，numberofcontent，completed为[0] 。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  校验文件......
)
set start_output=%start_output%	计算进度......{\n}
if  "!showstartcompletedpercent!"=="true" (
	if "!logging!"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  更新动画：阶段-计算读取进度，进度-0.6，方块数量-0
	)
	cls
	echo 		启动进度      
	echo ------------------------------------------
	echo.
	echo ------------------------------------------
	echo 启动阶段：计算读取进度
	echo 启动进度：0.6%%%
	if !furtherstartinformation! == true cecho 输出：%start_output%
) else (
	echo 计算读取进度......
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m从number_of_props.txt中读取numberofprops为[%%s] .\033[0m\n" "%numberofprops%"
)
set /p numberofcontents= < data\defaultsettings_batversion\number_of_skills.txt
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 从number_of_skills.txt中读取文本并作为变量numberofcontents（tips_in_script.txt中项目数量）的值：[%numberofcontents:~0,-1%]。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m从number_of_skills.txt中读取numberofcontents为[%%s] .\033[0m\n" "%numberofcontents%"
)
set /p numberofprops= < data\defaultsettings_batversion\number_of_props.txt
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 从number_of_props.txt中读取文本并作为变量numberofprops（options.ini中项目数量）的值：[%numberofprops:~0,-1%]。
)
set /a propnum=%numberofcontents%+%numberofprops%
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 设置propnum（启动将要读取的项目数量）设为numberofcontents[%numberofcontents:~0,-1%]和numberofprops[%numberofprops:~0,-1%]之和：[%propnum%]。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37mpropnum 设置为 [%%s] .\033[0m\n" "%numberofcontents%"
)
if  "%preloadtips%"=="false" (
	set  propnum=%numberofprops%
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 但由于无需预加载提示资源包，只需要把propnum设为numberofprops[%numberofprops:~0,-1%]即可（当前设置为[%numberofprops:~0,-1%]）。
	)
	if "%debugmode%"=="true" (
		busybox printf "\033[1;43;37mpreloadtips 为 [%%s] ，重新设置 propnum 为 [%%s] .\033[0m\n" "%preloadtips%" "%propnum%"
	)
)
set /a percentofaoption=10000/%propnum%
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37mpercentofaoption 设置为 [%%s] .\033[0m\n" "%percentofaoption%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 将每一个项的占比设为万分之[%percentofaoption%]（虽然变量名percentofaoption不是这意思但也无所谓了）。
)
if "%1"=="true" (
	set a_little_tip=默认的，因为还没被设置（修改功能7-1-3来解决）
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 此次为正常启动，把主界面的小提示（a_little_tip）设置为[!a_little_tip!]，以免没有读取提示资源包然后显示空的。
	)
)
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 获取当前窗口的PID（说明白点就是窗口标题是这个的）......
)
set start_output=%start_output%	获取PID......{\n}
if  "!showstartcompletedpercent!"=="true" (
	if "!logging!"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging%  更新动画：阶段-获取PID，进度-1.3，方块数量-0
	)
	cls
	echo 		启动进度
	echo ------------------------------------------
	echo.
	echo ------------------------------------------
	echo 启动阶段：获取PID
	echo 启动进度：1.3%%%
	if !furtherstartinformation! == true cecho 输出：%start_output%
) else (
	echo 获取PID......
)
set windowtitle=真的啥也不是啊的工具箱-正在启动：PID获取校验%random%
title %windowtitle%
for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq cmd.exe" /fi "windowtitle eq %windowtitle%" /nh`) do set main_script_PID=%%i 
if "!main_script_PID:~0,1!"=="没" (
	for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq cmd.exe" /fi "windowtitle eq 管理员:  %windowtitle%" /nh`) do set main_script_PID=%%i 
	if "!main_script_PID:~0,1!"=="没" (
        for /f "usebackq tokens=2 delims= " %%i in (`tasklist /fi "imagename eq cmd.exe" /fi "windowtitle eq 暂缺" /nh`) do set main_script_PID=%%i
        if "!main_script_PID:~0,1!"=="没" (
		    set main_script_PID=未知
        )
	)
)
if "%logging%"=="true" (
	if not "!main_script_PID!"=="未知" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取成功，PID为[%main_script_PID%]。
	) else (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% PID读取失败，返回值为[%errorlevel%]。
	)
)
if not "!main_script_PID!"=="未知" (
	set start_output=%start_output%	获取成功，PID为!main_script_PID:~0,-1!......{\n}
) else (
	set start_output=%start_output%	获取失败......{\n}
)	
if  not "!showstartcompletedpercent!"=="true" (
	echo 进程编号 ：%main_script_PID%
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 开始读取options.ini......
)
if not "!showstartcompletedpercent!"=="true" (
	echo 读取options.ini......
)
set start_output=%start_output%	读取options.ini......{\n}
if "%debugmode%"=="true" (
	echo.	
)
title 真的啥也不是啊的工具箱-正在启动
for /f "usebackq delims=" %%i in (options.ini) do (
	set /a completed+=!percentofaoption!
	if "!logging!"=="true" call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将完成的启动进度增加[!percentofaoption!]（当前为!completed!）
	set option=%%i 
	for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set prop=%%i & set value=%%j
	for /f "usebackq tokens=1-2 delims='.'" %%i in (`echo !prop!`) do set prop_label=%%i & set prop=%%j
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop!`) do set prop=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !value!`) do set value=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop_label!`) do set prop_label=%%i
	if not "!prop:~0,2!"=="//" set !prop!=!value!
	if not "!prop:~0,2!"=="//" if "!debugmode!"=="true" (
		busybox printf "\033[1;43;37m读取到 类别：%%s， 属性：%%s，值：%%s\033[0m\n" "!prop_label!" "!prop!" "!value!"
	)
	
	
	if not "!prop:~0,2!"=="//" if !logging! == true call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将[!prop!]设置为[!value!]。
	if not "!prop:~0,2!"=="//" if "!debugmode!"=="true" (
		busybox printf "\033[1;46;37m%%s 设置为 [%%s] .\033[0m\n" "!prop!" "!value!"
	)
	if not "!prop:~0,2!"=="//" set /a numberofprop+=1
	if not "!prop:~0,2!"=="//" if !logging! == true call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将变量numberofprop（读取到的配置数量）自加1（当前为!numberofprop!）。
	if not "!prop:~0,2!"=="//" if not exist data\defaultsettings_batversion\first_start_sign (
		if "!showstartcompletedpercent!"=="true" (
			set /a comleted_int=!completed!/100
			cls
			echo 		启动进度
			echo ------------------------------------------
			if !completed! LEQ 500 if !completed! GEQ 1 echo.	 
			if !completed! LEQ 1000 if !completed! GEQ  501 echo  ■ 
			if !completed! LEQ 1500 if !completed! GEQ 1001 echo  ■■ 
			if !completed! LEQ 2000 if !completed! GEQ 1501 echo  ■■■ 
			if !completed! LEQ 2500 if !completed! GEQ 2001 echo  ■■■■ 
			if !completed! LEQ 3000 if !completed! GEQ 2501 echo  ■■■■■ 
			if !completed! LEQ 3500 if !completed! GEQ 3001 echo  ■■■■■■ 
			if !completed! LEQ 4000 if !completed! GEQ 3501 echo  ■■■■■■■ 
			if !completed! LEQ 4500 if !completed! GEQ 4001 echo  ■■■■■■■■ 
			if !completed! LEQ 5000 if !completed! GEQ 4501 echo  ■■■■■■■■■ 
			if !completed! LEQ 5500 if !completed! GEQ 5001 echo  ■■■■■■■■■■ 
			if !completed! LEQ 6000 if !completed! GEQ 5501 echo  ■■■■■■■■■■■ 
			if !completed! LEQ 6500 if !completed! GEQ 6001 echo  ■■■■■■■■■■■■ 
			if !completed! LEQ 7000 if !completed! GEQ 6501 echo  ■■■■■■■■■■■■■ 
			if !completed! LEQ 7500 if !completed! GEQ 7001 echo  ■■■■■■■■■■■■■■ 
			if !completed! LEQ 8000 if !completed! GEQ 7501 echo  ■■■■■■■■■■■■■■■ 
			if !completed! LEQ 8500 if !completed! GEQ 8001 echo  ■■■■■■■■■■■■■■■■ 
			if !completed! LEQ 9000 if !completed! GEQ 8501 echo  ■■■■■■■■■■■■■■■■■ 
			if !completed! LEQ 9500 if !completed! GEQ 9001 echo  ■■■■■■■■■■■■■■■■■■ 
			if !completed! LEQ 9999 if !completed! GEQ 9501 echo  ■■■■■■■■■■■■■■■■■■■ 
			if !completed! GEQ 10000 echo  ■■■■■■■■■■■■■■■■■■■■ 
			echo ------------------------------------------
			if !completed! LEQ 9999 echo 启动阶段：读取options.ini（!numberofprop!/!numberofprops:~0,-1!）
			if !completed! LEQ 9999 echo 启动进度：!comleted_int!.!completed:~2,2!%%%
			if !completed! GEQ 10000 echo 启动阶段：读取options.ini（!numberofprop!/!numberofprops:~0,-1!）
			if !completed! GEQ 10000 echo 启动进度：100.00%%%
			if !furtherstartinformation! == true cecho 输出：%start_output%
			if "!logging!"=="true" (
				if !completed! LEQ 500 if !completed! GEQ 1 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-0
				if !completed! LEQ 1000 if !completed! GEQ 501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-1
				if !completed! LEQ 1500 if !completed! GEQ 1001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-2
				if !completed! LEQ 2000 if !completed! GEQ 1501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-3
				if !completed! LEQ 2500 if !completed! GEQ 2001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-4
				if !completed! LEQ 3000 if !completed! GEQ 2501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-5
				if !completed! LEQ 3500 if !completed! GEQ 3001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-6
				if !completed! LEQ 4000 if !completed! GEQ 3501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-7
				if !completed! LEQ 4500 if !completed! GEQ 4001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-8
				if !completed! LEQ 5000 if !completed! GEQ 4501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-9
				if !completed! LEQ 5500 if !completed! GEQ 5001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-10
				if !completed! LEQ 6000 if !completed! GEQ 5501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-11
				if !completed! LEQ 6500 if !completed! GEQ 6001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-12
				if !completed! LEQ 7000 if !completed! GEQ 6501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-13
				if !completed! LEQ 7500 if !completed! GEQ 7001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-14
				if !completed! LEQ 8000 if !completed! GEQ 7501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-15
				if !completed! LEQ 8500 if !completed! GEQ 8001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-16
				if !completed! LEQ 9000 if !completed! GEQ 8501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-17
				if !completed! LEQ 9500 if !completed! GEQ 9001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-18
				if !completed! LEQ 9999 if !completed! GEQ 9501  call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-19
				if !completed! GEQ 10000  call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取options.ini（!numberofprop!/!numberofprops:~0,-1!），进度-!comleted_int!.!completed:~2,2!，方块数量-20
			)
		)
	)
)
if not exist data\ (
	if "%logging%"=="true" (
		call log.bat 4 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% data文件夹不见了......脚本将会无法运行，退出......
	)
	echo ---------------------------------------------------------------
	echo data文件夹不见了...... 
	echo 无法继续启动，可以从原下载地址下载一次补全文件再来启动（按任意键退出）
	pause > nul 
	exit
)
if not exist options.ini (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 诶，我options.ini去哪了？？？跳转到修复options.ini处吧
	)
	goto 修复options.ini
)
set files_in_file_list=0
for /f "usebackq tokens=1 delims=" %%i in (data\file_list.txt) do set /a files_in_file_list+=1
set files_in_file=0
set /a filesinfile=!files_in_file_list!
for %%i in (*) do set /a files_in_file+=1
if not exist cache\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% cache文件夹不见了，将会重新创建，但可能会出现未知问题......
	)
	echo ---------------------------------------------------------------
	echo cache文件夹不见了...... 
	md cache
	echo 这可能会使脚本出现未知问题，已经重新创建原来的目录（按任意键继续启动）
	pause > nul 
)
if not exist backups\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% backups文件夹不见了，将会重新创建，所有备份文件可能已经丢失......
	)
	echo ---------------------------------------------------------------
	echo backups文件夹不见了...... 
	md backups
	echo true > backups\fixed
	echo 所有备份文件已经丢失，已经重新创建原来的目录（按任意键继续启动）
	pause > nul 
)
if not exist edxposed\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% edxopsed文件夹不见了，将会无法使用一键安装edxposed功能......
	)
	echo edxposed文件夹不见了...... 
	echo 一键安装edxposed功能将不可用（按任意键继续启动）
	pause > nul 
)
if not exist extensions\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% extensions文件夹不见了，所有拓展部可能已经丢失.....
	)
	echo ---------------------------------------------------------------
	echo extensions文件夹不见了...... 
	md extensions
	md extensions\data	
	echo true >extensions\fixed
	echo true >extensions\data\fixed
	echo 已经重新创建目录，但是所有拓展包已经丢失（按任意键继续启动）
	pause > nul 
)
if not exist firmware\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% firmware文件夹不见了，一键root将会不可用.....
	)
	echo ---------------------------------------------------------------
	echo firmware文件夹不见了...... 
	echo 一键root将会不可用（按任意键继续启动）
	pause > nul 
)
if not exist saves\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% saves文件夹不见了，所有保存的数据可能已经丢失.....
	)
	echo ---------------------------------------------------------------
	echo saves文件夹不见了...... 
	md saves
	md saves\log
	echo true > saves\log\fixed
	md saves\prop_config
	echo true > saves\prop_config\fixed
	md saves\variables
	echo true > saves\variables\fixed
	echo 已经重新创建了目录，所有保存的数据可能已经丢失（按任意键继续启动）
	pause > nul 
)
if not exist systrace\ (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% systrace文件夹不见了，所有保存的数据可能已经丢失.....
	)
	echo ---------------------------------------------------------------
	echo systrace文件夹不见了...... 
	md systrace
	echo 已经重新创建目录，问题不是很大，但以后更新可能会出现未知问题（按任意键继续启动）
	pause > nul 
)
if not !files_in_file! GEQ !filesinfile! (
	set /p show_file_missing_tip= < data\defaultsettings_batversion\file_missing_tip.txt
	set show_file_missing_tip=!show_file_missing_tip:~0,-1!
	if "!show_file_missing_tip!"=="never_show" (
		if "%logging%"=="true" (
			call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 文件夹中貌似有文件缺失（!files_in_file!/!filesinfile!），此次跳过提示
		)
		goto 继续启动脚本
	)
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 文件夹中貌似有文件缺失（!files_in_file!/!filesinfile!），询问是否继续启动
	)
	set start_output=%start_output%	疑似文件丢失......{\n}
	cls
	echo ------------------------------------警告------------------------------------
	echo 文件里貌似有文件丢失（文件夹中!files_in_file!个，应有!filesinfile!个）
	echo 继续启动吗?（输入yes继续，ignore忽略且不再显示，check检查缺失文件，其他为取消）
	set input=no
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
	)
	set /p input=你的选项：
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)
	if "!input!"=="yes" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，将会继续启动
		)
		goto 继续启动脚本
	)
	if "!input!"=="ignore" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，将会忽略此提示
		)
		echo never_show > data\defaultsettings_batversion\file_missing_tip.txt
		goto 继续启动脚本
	)

	if "!input!"=="check" (
		set missing_file_count=0
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，将会检查文件夹中的文件
		)
		cls
		set /a danger_point_total=0
		echo ----------------------------文件检查列表----------------------------
		echo 缺失的文件：
		echo.
		echo --------------------
		for /f "usebackq tokens=1-4 delims=;" %%i in (data\file_list.txt) do (
			set checking_file=%%i
			set file_description=%%j
			set danger_point=%%k
			set damaged_feature=%%l
			set file_exist=false
			if exist !checking_file! set file_exist=true
			if "!file_exist!"=="false" (
				if "%logging%"=="true" (
					call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 文件[!checking_file!]丢失-描述[!file_description!],风险指数[!danger_point!],损坏功能[!danger_point!]
				)
				echo 文件名：!checking_file!  
				echo 	!file_description!
				echo 	风险指数：!danger_point!
				set /a danger_point_total+=!danger_point!
				:损坏功能判定
				if !damaged_feature! GEQ 4 echo 	可能损坏工具箱的基础功能 & set /a damaged_feature-=4
				if !damaged_feature! GEQ 2 echo 	可能损坏adb一类的功能 & set /a damaged_feature-=2
				if !damaged_feature! GEQ 1 echo 	可能损坏刷机一类的功能 & set /a damaged_feature-=1
				if !damaged_feature! GEQ 1 goto 损坏功能判定
				set /a missing_file_count+=1 
				echo --------------------
			)
		)
		if "%logging%"=="true" (			
			call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat 未知 %logging% 检查结果：共计!missing_file_count!个（风险指数总计：!danger_point_total!）
		)
		echo	共计!missing_file_count!个（风险指数总计：!danger_point_total!）
	echo 可以试着重新下载工具包，或者去网上找和求助他人
	echo （按任意键继续启动）
	pause > nul
	goto 继续启动脚本
	)
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，不为yes或其他选项，将会退出......
	)
	echo 那么，按任意键退出......
	pause > nul
	exit
)
:继续启动脚本
if "!logging!"=="true" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% logging为true，将会添加logging_sign。
	)
	echo true > data\defaultsettings_batversion\logging\logging_sign
	if "%debugmode%"=="true" (
		busybox printf "\033[1;43;37m添加show_loaded_percent_sign......\033[0m\n"
	)
) else ( 
	if "%debugmode%"=="true" (
		busybox printf "\033[1;43;37m移除show_loaded_percent_sign......\033[0m\n"
	)
	if  exist data\defaultsettings_batversion\logging\logging_sign del data\defaultsettings_batversion\logging\logging_sign
)
if "!showstartcompletedpercent!"=="true" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% showstartcompletedpercent为true，将会添加show_loaded_percent_sign（有了也无所谓）。
	)
	echo true > data\defaultsettings_batversion\show_loaded_percent_sign
	if "%debugmode%"=="true" (
		busybox printf "\033[1;43;37m添加show_loaded_percent_sign......\033[0m\n"
	)
) else ( 
	if "%debugmode%"=="true" (
		busybox printf "\033[1;43;37m移除show_loaded_percent_sign......\033[0m\n"
	)
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% showstartcompletedpercent不为true，将会移除show_loaded_percent_sign（如果有的话）。
	)
	if  exist data\defaultsettings_batversion\show_loaded_percent_sign del data\defaultsettings_batversion\show_loaded_percent_sign
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnumberofprops 设置为 [%%s] .\033[0m\n" "!numberofprops!" 
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在data/defaultsettings_batversion/number_of_props.txt 中写入 %%s.\033[0m\n" "!numberofprop!" 
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将变量numberofprop[!numberofprop!]写入number_of_props.txt。
)
echo %numberofprop% > data\defaultsettings_batversion\number_of_props.txt
set /a percentofoptions=%numberofprops%*10000/%propnum%
if "%logging%"=="true" (
	call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算得options.ini的读取过程占整个读取过程的万分之[!percentofoptions!]。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mpercentofoptions 设置为 [%%s] .\033[0m\n" "!percentofoptions!" 
)
set completed=%percentofoptions%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mcompleted 设置为 [%%s] .\033[0m\n" "!completed!" 
)
if "%firststart%"=="true" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 跳转到首次启动设置和介绍......
	)
	goto 首次启动
)
if  "%preloadtips%"=="false" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 无需加载提示资源包，直接跳转到等待进入......
	)
	if "%debugmode%"=="true" (
		busybox printf "\033[1;42;37m无需加载提示资源包，直接跳转到等待进入\033[0m\n" 
	)
	goto 等待进入
)
set /a percentofskills=10000-%percentofoptions%
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算得读取tips_in_script.txt占整个读取过程的万分之[!percentofskills!]。
)
set /a percentofaskill=%percentofskills%/%numberofcontents%
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算得每读取一个提示占整个读取过程的万分之[!percentofaskill!]（%percentofskills%/%numberofcontents%）。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37percentofaskill 设置为 [%%s] .\033[0m\n" "!percentofaskill!" 
)
if "%debugmode%"=="true" (
	if "%logging%"=="true" (
		call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% debug模式开了，暂停让用户看一下......
	)
	busybox printf "\033[1;42;37m\n看完了按任意键继续就行\033[0m\n"
	pause > nul
	busybox printf "\033[1;42;37m（一条不怎么样的分割线）\033[0m\n\n"
)	
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 开始读取tips_in_script.txt......
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m读取data文件夹中的tips_in_script.txt作为脚本中的提示......\033[0m\n"
)
if not "!showstartcompletedpercent!"=="true" (
	echo 读取tips_in_script.txt......
)
	set start_output=%start_output%	读取tips_in_script.txt......{\n}
set numberofskills=0
set numberofcontent=0
set numberoftips=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnumberofskills 设置为 [%%s] .\033[0m\n" "!numberofskills!" 
)
for /f "usebackq delims=" %%i in (data\tips_in_script.txt) do (
	if not "!prop:~0,2!"=="//" set /a numberofcontent+=1
	if "%logging%"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将变量numberofcontent（读取到的内容数量）自加1（当前为!numberofcontent!）。   
	)
	set /a completed+=!percentofaskill!
	if "%logging%"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将完成的启动进度增加[!percentofaskill!]（当前为!completed!）   
	)
	set option=%%i 
	for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set prop=%%i 
	for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set value=%%j
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop!`) do set prop=%%i
	if not "!prop:~0,2!"=="//" set !prop!=!value!
	if not "!prop:~0,2!"=="//" if "%logging%"=="true" (
		call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将提示[!prop!]设置以下内容：!value!
	)
	if not "!prop:~0,2!"=="//" if "!debugmode!"=="true" (
		if "!showskillcontent!"=="true" (
			busybox printf "\033[1;43;37m读取到 提示名：%%s，内容：%%s\033[0m\n" "!prop!" "!value!"
			busybox printf "\033[1;46;37m%%s 设置为 [%%s] .\033[0m\n" "!prop!" "!value!"
		)
	)
	if not "!prop:~0,2!"=="//" for /f "usebackq tokens=1-3 delims=_" %%i in (`echo !prop!`) do (
		set type=%%k
		if "!type!"=="skill" (
			set /a numberofskills+=1
			if "%logging%"=="true" (
				
				call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 这是一个在"你知道吗？"里的内容，让这玩意的变量自加1（numberofskills，当前为!numberofskills!）
			)
			if "%debugmode%"=="true" (
				if "!showskillcontent!"=="true" (
					busybox printf "\033[1;46;37mnumberofskills 设置为 [%%s] .\033[0m\n" "!numberofskills!" 
				)
			)
			if "!debugmode!"=="true" (
				busybox printf "\033[1;43;37m读取到的是一个你知道吗中的内容（当前%%s个）\033[0m\n" "!numberofskills!"
			)
		) else (
			if "!type!"=="tipmain" (
				set /a numberoftips+=1
				if "%logging%"=="true" (
					
					call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 这是一个在小提示里的内容，让这玩意的变量自加1（numberoftips，当前为!numberoftips!）
				)
				if "%debugmode%"=="true" (
					if "!showskillcontent!"=="true" (
						busybox printf "\033[1;46;37mnumberoftips 设置为 [%%s] .\033[0m\n" "!numberoftips!" 
					)
				)
				if "!debugmode!"=="true" (
					busybox printf "\033[1;43;37m读取到的是一个在主页的小提示里中的内容（当前%%s个）\033[0m\n" "!numberoftips!"
				)
			) else ( 
				if "!debugmode!"=="true" (
					busybox printf "\033[1;43;37m这只是一个普通的提示\033[0m\n"
				)
			)
		)
	)
	if not "!prop:~0,2!"=="//" if "!showstartcompletedpercent!"=="true" (
		cls
		echo 		启动进度
		echo ------------------------------------------
		if !completed! LEQ 500 if !completed! GEQ 1 echo. 
		if !completed! LEQ 1500 if !completed! GEQ 1001 echo  ■■ 
		if !completed! LEQ 2000 if !completed! GEQ 1501 echo  ■■■ 
		if !completed! LEQ 2500 if !completed! GEQ 2001 echo  ■■■■ 
		if !completed! LEQ 3000 if !completed! GEQ 2501 echo  ■■■■■ 	
		if !completed! LEQ 3500 if !completed! GEQ 3001 echo  ■■■■■■ 
		if !completed! LEQ 4000 if !completed! GEQ 3501 echo  ■■■■■■■ 
		if !completed! LEQ 4500 if !completed! GEQ 4001 echo  ■■■■■■■■ 
		if !completed! LEQ 5000 if !completed! GEQ 4501 echo  ■■■■■■■■■ 
		if !completed! LEQ 5500 if !completed! GEQ 5001 echo  ■■■■■■■■■■ 
		if !completed! LEQ 6000 if !completed! GEQ 5501 echo  ■■■■■■■■■■■ 
		if !completed! LEQ 6500 if !completed! GEQ 6001 echo  ■■■■■■■■■■■■ 
		if !completed! LEQ 7000 if !completed! GEQ 6501 echo  ■■■■■■■■■■■■■ 
		if !completed! LEQ 7500 if !completed! GEQ 7001 echo  ■■■■■■■■■■■■■■ 
		if !completed! LEQ 8000 if !completed! GEQ 7501 echo  ■■■■■■■■■■■■■■■ 
		if !completed! LEQ 8500 if !completed! GEQ 8001 echo  ■■■■■■■■■■■■■■■■ 
		if !completed! LEQ 9000 if !completed! GEQ 8501 echo  ■■■■■■■■■■■■■■■■■ 
		if !completed! LEQ 9500 if !completed! GEQ 9001 echo  ■■■■■■■■■■■■■■■■■■ 
		if !completed! LEQ 9999 if !completed! GEQ 9501 echo  ■■■■■■■■■■■■■■■■■■■ 
		if !completed! GEQ 10000 echo  ■■■■■■■■■■■■■■■■■■■■ 
		echo ------------------------------------------	
		if !completed! LEQ 11000 echo 启动阶段：读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!）
		if !completed! LEQ 9999 echo 启动进度：!completed:~0,2!.!completed:~2,2!%%%
		if !completed! GEQ 10000 echo 启动进度：100.00%%%
		if !furtherstartinformation! == true cecho 输出：%start_output%
		if "!logging!"=="true" (
			if !completed! LEQ 500 if !completed! GEQ 1 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-0
			if !completed! LEQ 1000 if !completed! GEQ 501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-1
			if !completed! LEQ 1500 if !completed! GEQ 1001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-2
			if !completed! LEQ 2000 if !completed! GEQ 1501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-3
			if !completed! LEQ 2500 if !completed! GEQ 2001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-4
			if !completed! LEQ 3000 if !completed! GEQ 2501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-5
			if !completed! LEQ 3500 if !completed! GEQ 3001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-6
			if !completed! LEQ 4000 if !completed! GEQ 3501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-7
			if !completed! LEQ 4500 if !completed! GEQ 4001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-8
			if !completed! LEQ 5000 if !completed! GEQ 4501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-9
			if !completed! LEQ 5500 if !completed! GEQ 5001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-10
			if !completed! LEQ 6000 if !completed! GEQ 5501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-11
			if !completed! LEQ 6500 if !completed! GEQ 6001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-12
			if !completed! LEQ 7000 if !completed! GEQ 6501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-13
			if !completed! LEQ 7500 if !completed! GEQ 7001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-14
			if !completed! LEQ 8000 if !completed! GEQ 7501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-15
			if !completed! LEQ 8500 if !completed! GEQ 8001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-16
			if !completed! LEQ 9000 if !completed! GEQ 8501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-17
			if !completed! LEQ 9500 if !completed! GEQ 9001 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-18
			if !completed! LEQ 9999 if !completed! GEQ 9501 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-19
			if !completed! GEQ 10000 call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-20
		)
	)
	set loadedtips=true
)
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取文件完成！
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnumberofcontent 设置为 [%%s] .\033[0m\n" "!numberofcontent!" 
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在data/defaultsettings_batversion/number_of_skills.txt 中写入 %%s.\033[0m\n" "!numberofcontent!" 
)
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把变量numberofcontent[!numberofcontent!]写进number_of_skills.txt......
)
echo %numberofcontent% > data\defaultsettings_batversion\number_of_skills.txt
if "%debugmode%"=="true" (
	if "%logging%"=="true" (
		call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% debug，暂停，懂的
)
	busybox printf "\033[1;42;37m\n看完了按任意键继续就行（你应该知道了对吧）\033[0m\n"
	pause > nul
	busybox printf "\033[1;42;37m（一条不怎么样的分割线x2）\033[0m\n\n\n"
)
if "%debugmode%"=="true" (
	if "%logging%"=="true" (
		
		call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把debug模式指引塞给用户看一下
	)
)
if "%debugmode%"=="true" (
	if "%firststart%"=="false" (
		echo ----------------------------------------------------
		echo 打开了《开发模式》的你看过来
		echo 调试信息主要有这几种
		busybox printf "\033[1;41;37m较为重要的信息       \033[0m\n"
		busybox printf "\033[1;43;37m读取/修改文件        \033[0m\n"
		busybox printf "\033[1;42;37m运行Windows命令      \033[0m\n" 
		busybox printf "\033[1;46;37m变量被修改           \033[0m\n"
		echo 总之，希望你用的开心
		echo 特别篇：%special%
		echo ----------------------------------------------------
		pause > nul
	)
)
echo 完成！
if "%firststart%"=="false" (goto 等待进入)
:首次启动
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m检测到首次启动\033[0m\n"
	busybox printf "\033[1;43;37m开始重置所有的用户设置......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 首次启动，重置用户设置......
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m设置data\defaultsettings_batversion\wireless_adb_ip.txt为unknown......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把started_times.txt写为0......
)
echo 1 > data\defaultsettings_batversion\started_times.txt
set /a started_times=0
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把wireless_adb_ip.txt写为unknown......
)
echo unknown > data\defaultsettings_batversion\wireless_adb_ip.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m设置file_missing_tip.txt为show......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把file_missing_tip.txt写为show......
)
echo show > data\defaultsettings_batversion\file_missing_tip.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m设置turn_off_logging_tip.txt为show......\033[0m\n"
)
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把turn_off_logging_tip.txt写为show......
)
echo show > data\defaultsettings_batversion\turn_off_logging_tip.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m进入设置和用前须知\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入设置和用前须知
)
cls
echo --------------------前言--------------------
type data\notice.txt
echo.
echo （按任意键继续）
echo --------------------------------------------
pause > nul
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 调查用户偏好：有没有光敏性癫痫？？
)
echo 在开始使用以前，需要了解一些关于你的信息
echo emmm......你是否有光敏性癫痫病史？（输入yes为是，no为否，默认为是）
set /p input=你的选择:
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="no" (goto 不存在)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 好吧看来他有。。。将变量noFlashLight设置为false......
)
set noFlashLight=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.noflashlight=true\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 在options.ini中插入[setting.noflashlight=true]......
)
echo setting.noflashlight=true >> options.ini
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 以后不要有闪光了
)
echo 了解了，接下来这个程序不会有高频的彩色闪烁
echo 我真的不想摊上事，谢谢你的理解
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：general.firststart=true >> general.firstart=false\033[0m\n"
)
:设置初始颜色
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把first_start_sign删掉......
)
del data\defaultsettings_batversion\first_start_sign
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 把options.ini里面的firststart改成false......
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="general.firststart=true" (
		echo general.firststart=false >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
echo （按任意键继续）
echo ---------------------------------------------------------------
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 询问用户设置默认颜色......
)
echo 请设置工具箱显示的颜色
echo 输入的值应当为两个数字/字母，第一个对应背景，第二个对应前景
echo 以下是可以输入的数字，例如黑底白字输入07(字母可以是小写)
echo    0 = 黑色       8 = 灰色
echo    1 = 蓝色       9 = 淡蓝色
echo    2 = 绿色       A = 淡绿色
echo    3 = 浅绿色     B = 淡浅绿色
echo    4 = 红色       C = 淡红色
echo    5 = 紫色       D = 淡紫色
echo    6 = 黄色       E = 淡黄色
echo    7 = 白色       F = 亮白色
echo 如果不输入或者输入错误的值将会在启动前恢复黑底白字
echo ---------------------------------------------------------------
set input=07
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选择:
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
)
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 他貌似选了%input%，把这个以setting.defaultcolor存进options.ini里......
)
color %input% >nul
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.defaultcolor=%%s\033[0m\n" "%input%"
)
echo setting.defaultcolor=%input% >> options.ini
echo 了解了，接下来将会进入工具箱
echo 将在3秒后开始重新读取.......
busybox sleep 3
goto 读取options.ini
:等待进入
if "!showstartcompletedpercent!"=="true" (
	cls
	echo 		启动进度
	echo ------------------------------------------
	echo  ■■■■■■■■■■■■■■■■■■■■ 
	echo ------------------------------------------
	echo 启动阶段：启动完成
	echo 启动进度：100.00%%%
	set start_output=!start_output!	完成！
	if "!furtherstartinformation!"=="true" (
		if not "%start_output%"=="\n" (
			if !furtherstartinformation! == true cecho 输出：%start_output%
		) else (
			echo 输出：
			echo 	无
		)
	)
	echo ------------------------------------------
)
if "!loadedtips!" == "true" (
	if %date_month_nospace% == 12 if "!date_day_nospace!"=="25" (	
	set special_tip=true
	set a_little_tip=!a_little_tip_christmas_special!
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是圣诞节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %date_month_nospace% == 1 if "!date_day_nospace!"=="1" (
	set special_tip=true
		set a_little_tip=!a_little_tip_new_year_special!
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是元旦节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %date_month_nospace% == 2 if "!date_day_nospace!"=="11" (
	set special_tip=true
		set a_little_tip=!a_little_tip_lunar_new_year_special!
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是春节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %time_hour_nospace% GEQ 1 if %time_hour_nospace% LEQ 4 (
	set special_tip=true
		set a_little_tip=!a_little_tip_stay_up_late_special!
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 现在很晚了，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
)
if "!loadedtips!" == "false" (
	if %date_month_nospace% == 12 if "!date_day_nospace!"=="25" (	
	set special_tip=true
	set a_little_tip=今天是圣诞节！Merry Christmas！
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是圣诞节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %date_month_nospace% == 1 if "!date_day_nospace!"=="1" (
	set special_tip=true
		set a_little_tip=今天是元旦节！元旦节快乐！
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是元旦节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %date_month_nospace% == 2 if "!date_day_nospace!"=="11" (
	set special_tip=true
		set a_little_tip=今天是大年初一！祝全家春节快乐团圆，迎接新的一年！
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是春节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
	if %time_hour_nospace% GEQ 1 if %time_hour_nospace% LEQ 4 (
	set special_tip=true
		set a_little_tip=熬夜可不是个好习惯哦，早点睡吧！
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 现在很晚了，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
		)
	)
)
if not "%not_raw_start%"=="true" (
	set special_tip=true
	set a_little_tip=非常不建议直接开script_batversion.bat来启动工具箱，可能出现未知特性
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 此次不为正常启动，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]，以免没有读取提示资源包然后显示空的。
	)
)
if %date_month_nospace% == 1 if "!date_day_nospace!"=="16" (
set special_tip=true
	set a_little_tip=十三怀旧生日快乐！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是春节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
	)
)
if %date_month_nospace% == 8 if "!date_day_nospace!"=="18" (
set special_tip=true
	set a_little_tip=SB1.0生日快乐！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是春节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
	)
)
if %date_month_nospace% == 9 if "!date_day_nospace!"=="11" (
set special_tip=true
	set a_little_tip=祝我自己生日快乐！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat  %main_script_PID% %logging% 今天是春节，把主界面的小提示（a_little_tip）设置为[%a_little_tip%]。
	)
)

::启动的时间点
set start_sec_1=%start_sec:~0,2%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_sec_1 设置为 [%%s] .\033[0m\n" "%start_sec_1%"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动秒数的整数部分：[!start_sec_1!]
)
::启动的时间点（小数部分）
set start_sec_0.01=%start_sec:~3,2%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_sec_0.01 设置为 [%%s] .\033[0m\n" "%start_sec_0.01%"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动秒数的小数部分：[!start_sec_0.01!]
)
::设置秒数（去除开头的0）
set time_complete=%time:~6,2%
if "%time_complete:~0,1%"=="0" (
	set time_complete=%time_complete:~1,1%
)
if "%start_time:~0,1%"=="0" (
	set time_complete=%time_complete:~1,1%
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动完成秒数去掉首位0之后：[!time_complete!]
)
::启动花费的时间（10ms）
set  start_time_opreation=(%time:~0,2%-%start_hour%)*360000+(%time:~3,2%-%start_min%)*6000+(%time:~6,2%-%start_sec_1%)*100+%time:~9,2%-%start_sec_0.01%
set /a start_time=%start_time_opreation%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_time 设置为 [%%s] .\033[0m\n" "%start_time%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算启动花费的时间（以10ms为单位）：[!start_time!]
)
::启动花费的时间（1s）
set /a start_time_int=%start_time%/100
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_time_int 设置为 [%%s] .\033[0m\n" "%start_time_int%"
)
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算启动花费的时间（以1s为单位）：[!start_time_int!]
)
::启动读取的数量
set /a start_read=%propnum%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_read 设置为 [%%s] .\033[0m\n" "%start_read%"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动时读取项目的数量：[!start_read!]
)
::启动读取一个用的时间（s/个*10000）
set /a start_readtime=1000000*%start_read%/%start_time%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_readtime 设置为 [%%s] .\033[0m\n" "%start_readtime%"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动时读取项目的速度（*10000）：[!start_readtime!]
)
set /a start_readtime_int=start_readtime/10000
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstart_readtime_int 设置为 [%%s] .\033[0m\n" "%start_readtime_int%"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 启动时读取项目的速度的整数部分：[!start_readtime_int!]
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 计算得到的启动速度：%start_readtime_int%.%start_readtime:~-4,5%条/秒
)
if exist cache\*.apk del cache\*.apk>nul
if not "%start_readtime%"=="" (
	echo 在%start_time_int%.%start_time:~-2,2%秒内加载了%start_read%条内容（%start_readtime_int%.%start_readtime:~-4,5%条/秒）
) else (
	echo 启动速度又计算错误了。。。
	echo 出错的表达式：!start_time_opreation!
	if  !started_times! == 10 echo 这是你第十次启动了，有什么问题或者发现什么bug的话可以跟我说哦（按任意键继续）& pause > nul
	if  !started_times! == 50 echo 这是你第五十次启动了，看来也算是个忠实的用户了（按任意键继续）& pause > nul
	if  !started_times! == 100 echo 这是你第一百次启动了，说实话我从来不觉得这个提示能被触发，但是如果你真的触发了......谢谢你的支持（按任意键继续）& pause > nul
	if !start_times! GEQ 101 echo 老忠实用户了，对吧（修改文件也可能吧）
	echo 将在3秒后进入菜单......
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  启动速度计算错误，错误的表达式已经输出在窗口中。
	)
	if "%debugmode%"=="true" (	
		busybox printf "\033[1;42;37m设置颜色......\033[0m\n"
	)
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 再次设置窗口颜色......
	)
	color %defaultcolor% 
	busybox sleep 3
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 在3秒后进入菜单......
	)	
	goto 选择器
)
if %start_readtime_int% GEQ 100 echo 这速度别太荒谬
if %start_readtime_int% GEQ 100 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度属于非常高的级别了（大于100）
	)
)
if %start_readtime_int% GEQ 50 if %start_readtime_int% LSS 100 echo 这速度真的很快了
if %start_readtime_int% GEQ 50 if %start_readtime_int% LSS 100 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度属于很高的级别了（50-100）
	)
)
if %start_readtime_int% GEQ 20 if %start_readtime_int% LSS 50 echo 你的硬盘速度挺快的
if %start_readtime_int% GEQ 20 if %start_readtime_int% LSS 50 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度属于比较高的级别（20-50）
	)
)
if %start_readtime_int% GEQ 10 if %start_readtime_int% LSS 20 echo 这加载速度算快的了
if %start_readtime_int% GEQ 10 if %start_readtime_int% LSS 20 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度属于中等偏上的级别（10-20）
	)
)
if %start_readtime_int% GEQ 5 if %start_readtime_int% LSS 10 echo 这加载速度不错
if %start_readtime_int% GEQ 5 if %start_readtime_int% LSS 10 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度属于处于中等水平（5-10）
	)
)
if %start_readtime_int% GEQ 3 if %start_readtime_int% LSS 5 echo 这加载速度还行
if %start_readtime_int% GEQ 3 if %start_readtime_int% LSS 5 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度比较慢（3-5）
	)
)
if %start_readtime_int% GEQ 1 if %start_readtime_int% LSS 3 echo 这加载速度相当的慢了
if %start_readtime_int% GEQ 1 if %start_readtime_int% LSS 3 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度相当的慢（1-3）
	)
)
if %start_readtime_int% LSS 1 echo 这速度还不是一般的慢
if %start_readtime_int% LSS 1 (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  当前的启动速度堪比蜗牛（小于1）
	)
)
set /p  show_turn_off_logging_tip= < data\defaultsettings_batversion\turn_off_logging_tip.txt
set show_turn_off_logging_tip=!show_turn_off_logging_tip:~0,-1!
if "!show_turn_off_logging_tip!"=="show" (
	if %start_readtime_int% LSS 4 (
		if "%logging%"=="true" (
			if "!input!"=="yes" (
				if "%logging%"=="true" (
					call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 当前的启动速度较慢，询问用户是否要将日志记录关闭......
				)
			)
			echo 检测到当前启动速度有点慢，要不要关闭日志记录以提升启动速度？
			echo 输入yes关闭，no保持开启，ignore忽略且不再显示
			set input=no
			if "%debugmode%"=="true" (
				busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
			)
			if "%logging%"=="true" (
				call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
			)
			set /p input=你的选项：
			if "%debugmode%"=="true" (
				busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
			)
			if "!input!"=="yes" (
				if "%logging%"=="true" (
					call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，将会关闭日志记录......拜拜了！
				)
				set logging=false
				if "%debugmode%"=="true" (
					busybox printf "\033[1;46;37mlogging 设置为 [%%s] .\033[0m\n" "%showeditor%"
				)
				echo 设置options.ini......
				if "%debugmode%"=="true" (
					busybox printf "\033[1;43;37m在options.ini中修改：debugging.logging=true >> debugging.logging=false\033[0m\n"
				)
				for /f "usebackq delims=" %%i in (options.ini) do (
					set option=%%i
					for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
					if "!option!"=="debugging.logging=true" (
						echo debugging.logging=false  >> options_reducted.ini
					) else (
						echo !option! >> options_reducted.ini
					)
				)
				rename options.ini options_last.ini
				rename options_reducted.ini options.ini
				del options_last.ini
				echo 完成！（按任意键继续启动）
				pause>nul
			)
			if "!input!"=="ignore" (
				if "%logging%"=="true" (
					call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了!input!，将会忽略此提示
				)
				echo never_show > data\defaultsettings_batversion\turn_off_logging_tip.txt
				echo 以后将不再展示此提示，在功能7-10-2可以关闭日志（按任意键继续启动）
				pause > nul
			)
		)
		echo 将会继续启动......
	)
)	
if  !started_times! == 10 echo 这是你第十次启动了，有什么问题或者发现什么bug的话可以跟我说哦（按任意键继续）& pause > nul
if  !started_times! == 50 echo 这是你第五十次启动了，看来也算是个忠实的用户了（按任意键继续）& pause > nul
if  !started_times! == 100 echo 这是你第一百次启动了，说实话我从来不觉得这个提示能被触发，但是如果你真的触发了......谢谢你的支持（按任意键继续）& pause > nul
if  !started_times! GEQ 101 echo 老忠实用户了，对吧
echo 将在3秒后进入菜单......
if "%debugmode%"=="true" (	
	busybox printf "\033[1;42;37m设置颜色......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 再次设置窗口颜色......
)
color %defaultcolor% 
busybox sleep 3
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 在3秒后进入菜单......
)
goto 选择器
:不存在
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 没有，这是个正常人
)
echo 了解了，接下来这个程序将会在需要强调的地方适当闪烁
echo 我怕某些人没有注意到那些需要强调的地方
echo 所以，谢谢你的理解
set noFlashLight=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnoFlashLight 设置为 [%%s] .\033[0m\n" "%noFlashLight%"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.noflashlight=false\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 在options.ini中插入[setting.noflashlight=false]。
)
echo setting.noflashlight=false >> options.ini
goto 设置初始颜色

:引导
cls
set /a started_times=1
echo -----------------------引导--------------------------
echo 欢迎来到真的啥也不是啊的工具箱%versionname%！
busybox sleep 2
echo -----------------------------------------------------
echo 本次更新的内容如下：
for /f "usebackq delims=" %%i in (data\whats_new.txt) do (
	set whats_new_text=%%i
	if "!whats_new_text!"=="[pause]" (
		echo 	（按任意键继续）
		pause > nul
	) else (
		if "!whats_new_text:~0,7!"=="[sleep:" (
			set sleep_time=!whats_new_text:~7,2147483647!
			busybox sleep !sleep_time:~0,-1!
		) else (
			cecho %%i{%defaultcolor%}{\n}
		)
	)
)
echo （按任意键继续）
pause > nul
echo.
echo 那么最近更新的就是这些了，在使用之前，需要先尝试连接设备吗？
echo 输入yes（都为小写）将会进入连接教程，其他将会跳过
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if not "%input%"=="yes" (
	echo 将会跳过教程，在3秒后进入主界面......
	busybox sleep 3
	goto 选择器
)
echo 那么将会进入连接设备教程......
echo.
echo.
echo 首先，想要破解手表，需要一根四点线
echo 可以在各大购物平台上搜索"小天才四点线"找到对应型号的线
echo 但是新版本的几个机型（Z7A,Z9等）的数据触点藏在SIM卡槽里面
echo 所以个别型号需要自四点线，可以在网上搜索教程
echo 如果你已经拥有了四点线，按任意键继续
pause > nul
echo.
echo 使用工具箱时，建议把版本降到2022-2023年发布的，效果最好
echo 因为新版本的各种限制，工具箱不能发挥最大作用
echo 所以在可能的情况下（新手建议在大佬指导下降级）
echo 尽量把版本降低一点（比如Z6癫疯版的2.3.0，1.4.2也行但有些过于古老）
echo 降级文件（小天才超级系统恢复）可以在各种小天才破解群的群文件里找到，
echo 可以在各个平台搜索，说不定能找到
echo 注：如果你是新手要进这些群的话不建议在里面问问题
echo 最好是拿了东西就走，不要在群里当死人（bushi）
echo 按任意键继续
pause > nul
echo.
echo 在连接以前，需要在拨号内输入*#0769651#*打开ADB
echo 用到电脑破解，需要用四点线把电脑和手表连接起来
echo 提示：Z6癫疯版的四点线连接时线头是朝左边，不是右边
echo 如果需要刷机，务必保持数据线的稳定
echo 连接好之后，按任意键继续
pause > nul
echo.
echo 在使用ADB（Android Debug Bridge的缩写，安卓调试桥）破解前
echo 需要先安装ADB驱动，接下来会自动打开安装界面
echo 在有显示设备连接后点击右下角的install按钮就能装驱动了
echo 安装完以后，回到这个窗口按任意键继续
busybox sleep 5
start extensions\ADBDriverInstaller.exe
pause > nul
echo.
echo 如果需要刷机，则需要用到高通的驱动
echo 接下来也同样会打开安装界面，但操作会相对复杂
echo 在弹出的窗口中，首先点击Next，再点一次Next
echo 接着在协议界面点击左边的I accept...选项，点击Next
echo 最后点击Install，在安装驱动的询问窗口全部点击安装就行了
busybox sleep 5
start extensions\QualcommUSBDriversForWindows.exe
pause > nul
echo.
echo 在一切就绪后，可以在工具箱中的功能2-6检测设备连接
echo 那么接下来将会进入工具箱（按任意键继续）
pause > nul
echo 在3秒后进入菜单......
busybox sleep 3
goto 选择器


:选择器
if "!started_times!"=="0" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 此次为用户第一次启动，将会带领用户进行使用前的配置。
	)
	goto 引导
)
set numberofevent1=0
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重置输入错误的次数为[!numberofevent1!]。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnumberofevent1 设置为 [%%s] .\033[0m\n" "%numberofevent1%"
)
:选择器不重置次数
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载菜单......
)
if "%logging%"=="true" (
	call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设置窗口标题：真的啥也不是啊的工具箱-主界面
)
title 真的啥也不是啊的工具箱-主界面
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 当前数据：加载时间：%date:~0,10%_%time:~0,8%，最近更新：%lastUpdate%，版本号：%versionname%
)
echo.
cls
echo ---------------------------------主界面------------------------------
echo 欢迎使用真的啥也不是啊的工具箱！（这是第!started_times!次启动了）
echo 加载时间：%date:~0,10%_%time:~0,8%
echo 最近更新：%lastUpdate%，版本号%versionname%
echo ---------------------------------------------------------------------
echo 已经开放的功能:
echo 1.关于基础的一些知识和准备工作
echo 2.连接设备/检测设备是否连接
echo 3.安装第三方应用（CaremeOS1.0以下和其部分版本）
echo 4.刷机工具箱（有比较大的风险，不建议初学者使用）
echo 5.备份手表上的文件
echo 6.适用于小棺材手表部分优化和自定义命令
echo 7.工具箱的设置和其他
echo 注：输入0可以退出
echo ---------------------------------------------------------------------
set /a random_tip_num=!random!%%!numberoftips!+1
if not !numberofevent1! GEQ 50 (
	if not "!special_tip!"=="true" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 本次未加载特殊提示，随机选取一个提示作为主界面的提示（当前选取的是第!random_tip_num!条）......
		)
			if "%debugmode%"=="true" (
			busybox printf "\033[1;42;37m本次未加载特殊提示，随机选取一个提示......\033[0m\n"
		)
		for /f "usebackq delims=" %%i in (`echo a_little_tipmain_!random_tip_num!`) do set tip_content= !%%i!
		if not "!tip_content!"==" " (
			cecho 一个小提示：!tip_content:~1,2147483647!{\n}
		) else (
			if "%logging%"=="true" (
				call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 小提示加载完成！
			)
			if "%debugmode%"=="true" (
				busybox printf "\033[1;42;37m加载失败了，将会显示默认的提示......\033[0m\n"
			)		
			if "%logging%"=="true" (
				call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 小提示加载失败，将显示默认提示......
			)
			cecho 一个小提示：!a_little_tip!{\n}
		)
	) else (
		if "%logging%"=="true" (
			call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载本次的特殊提示......
		)
		if "%debugmode%"=="true" (
			busybox printf "\033[1;42;37m本次加载了特殊提示......\033[0m\n"
		)
		cecho 一个小提示：%a_little_tip%{\n}
	)
) else (
	echo 一个小提示：其实你已经这样浪费了相当长的一段时间了
)
echo ---------------------------------------------------------------------
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 在0.2秒后请求用户输入（战术性延迟）......
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mrandom_tip_num 设置为 [%%s] .\033[0m\n" "%random_tip_num%"
)
busybox sleep 0.2
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[%input%]，判断输入的内容符合的条件......
)
if "%input%"=="0" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了0，将会退出......开溜！
	)
	if !numberofevent1! GEQ 20 (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 但是他按错这么多次啥也不干就走了是什么意思。。。
		)
	)
	if %numberofevent1% LSS 20 echo 感谢使用！（按任意键退出）
	if %numberofevent1% GEQ 20 echo 好好好按了这么多次啥也不干就退了是吧（按任意键退出）
	pause > nul  
	exit
)
if "%input%"=="1" (goto 基础知识)
if "%input%"=="2" (goto 连接设备)
if "%input%"=="3" (goto 安装应用)
if "%input%"=="4" (goto 刷机工具箱)
if "%input%"=="5" (goto 备份文件)
if "%input%"=="6" (goto 优化系统)
if "%input%"=="7" (goto 设置与其他)
if "%input%"=="8"  (echo 不错的想法，但是我还没做功能8（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="114" (echo 总感觉有点不对劲（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="1145" (echo 总感觉有点不对劲（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="11451" (echo 总感觉有点不对劲（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="0116" (echo 十三怀旧的生日欸（按任意键返回菜单） & pause > nul & goto 选择器)
if "%input%"=="116" (echo 十三怀旧的生日欸（按任意键返回菜单） & pause > nul & goto 选择器)
if "%input%"=="0818" (echo SB1.0的生日欸（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="911" (echo 真的啥也不是啊的的生日欸（按任意键返回菜单） & pause > nul & goto 选择器)
if "%input%"=="0911" (echo 真的啥也不是啊的生日欸（按任意键返回菜单） & pause > nul & goto 选择器)
if "%input%"=="1002" (echo 表扬221626（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="114514"  (echo 恶臭的数字（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="1919810" (echo 恶臭的数字（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="15074880378" (echo LL坤Gie的电话（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="1145141919810" (echo 恶臭的数字（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="today" (echo 今天是!date_month_nospace!月!date_day_nospace!日（按任意键返回菜单）& pause > nul & goto 选择器)
if "%input%"=="wjj" (echo 我们亲爱的语文老师（按任意键爆炸）& echo 会有可能导致光敏性癫痫的闪光，有病史的把窗口关掉吧  & pause > nul & goto 爆炸)
set /a numberofevent1+=1
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 没有符合输入的选项，将输入错误的次数自加1（当前为[!numberofevent1!]）。
)
if "!numberofevent1!"=="20" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 有一说一，这个人是真的很无聊（当前连续输入错误的次数已经超过20）
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mnumberofevent1 设置为 [%%s] .\033[0m\n" "%numberofevent1%"
)
if %numberofevent1% GEQ 20 echo 你没事吧......你已经这么按了%numberofevent1%次了（按任意键返回菜单）& if  %logging% == true call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  这人已经这么按超过20次了。。。
if %numberofevent1% LSS 20 echo 你貌似输错了......（按任意键返回菜单）
pause > nul
goto 选择器不重置次数
:爆炸
if "%logging%"=="true" (
	call log.bat 4 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 由于某种不可抗因素（亲爱的王老师），程序爆炸了......
)
title 真的啥也不是啊的工具箱-原地爆炸
echo 你竟然停下来看到了这段文字，这使我充满了决心
set boom=0
:爆炸循环
echo %random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%%random%
if !noflashlight! == false color %random:~0,2%
set /a boom+=1
if %boom% GEQ 100 exit
goto 爆炸循环
:基础知识
cls
title 真的啥也不是啊的工具箱-基础知识
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了基础知识板块（1）。
)
echo ------------------------------基础知识--------------------------------
echo 在开始破解以前学习一些基础知识，从某种意义上来说也是一种明智的选择吧
echo 但是再怎么说，我不是神，只是个萌新，难免会有错误的地方，所以这里的文本就仅供参考一下吧
echo 想了解些什么？
echo 1.关于连接设备
echo 2.关于安装第三方应用
echo 3.关于root教程
echo 4.关于更多的帮助（SB1.0工具箱）
echo 注：输入0可以返回上一级
set input=null
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 选择器)
if "%input%"=="1" (goto 关于连接设备)
if "%input%"=="2" (goto 安装第三方)
if "%input%"=="3" (goto 关于root)
if "%input%"=="4" (
	echo ----------------SB1.0的工具箱----------------
	echo 请选择执行的方式（默认为窗口内）
	echo 1.在窗口内执行
	echo 2.在窗口外启动
	set input=null
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
	)
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)
	set /p input=你的选项：
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)
	if "!input!"=="1" call SB1.0-ADB_introduction.bat	
	if "!input!"=="2" start SB1.0-ADB_introduction.bat	
)
echo 完成！（按任意键返回菜单）
pause > nul
goto 基础知识 
:关于连接设备
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了基础知识板块（1）中的关于连接设备板块（1）。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载连接设备文本第1页......
)
echo ----------------------------关于连接设备------------------------------
echo 如果想用ADB来调试你的手表，最最最基本的事就是先把ADB打开                                              
echo 在特定版本打开拨号，输入*#0769651#*，在出现的页面勾选打开ADB就行                 
echo 如果想把你的设备连接到电脑上，那就会用到一条数据线
echo 关于数据线，可以在网购平台上搜索“小天才四点线”之类的词条，一般都会有
echo 买到对应机型的四点线后，就可以用你的手表连接到电脑上了
echo 但是有的机型（比如Z7A）这一类数据触点只有两个是外露的，其他的在SIM卡槽里面
echo 这时候就需要自制一根四点线了（可以搜索教程）
echo 但是要想把你的设备用四点线成功连接到电脑上，不仅需要手，还需要安装驱动
echo 在破解过程中会用到ADB驱动和9008驱动，可以选择在网上搜索或者加群（见主菜单）
echo 成功安装驱动后，把你的手表连接到电脑上，一般电脑就可以识别出来了
echo 右键“此电脑”，点击“管理”，在窗口左上角一栏的下面点击“设备管理器”
echo 展开“通用串行总线控制器”，一般来说里面有显示一个叫做
echo Qualcomm USB Composite Device 90B8或者
echo 在最外层有一个ADB interface device之类的东西就算成功了
echo 那么到底要怎么样才算真正能连接成功呢
echo 在ADB工具箱里面输入adb devices并按下回车，如果在输出List of devices attached
echo 下面有输出别的，例如43cc9b8 device，就算是连上了
echo （按任意键查看下一页）
echo ----------------------------页码 1/2----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载连接设备文本第2页......
)
echo 再进一步讲，要怎么样才能真正使用ADB呢？
echo 一般来说，在下面输出的那一行会有别的情况，下面会一一列举解决方法
echo （设备名） offline：设备离线，可以把手表的数据线拔了重插
echo （设备名） authorizing：设备还正在授权，可以再稍等一会或者拔掉重插
echo （设备名） unauthorized：设备还没授权，可以试着重启一次手表
echo 其他的情况这里没列举，如果后面的单词不是device就都有问题
echo 可以多拔掉再重新插几次，也许会有用
echo 在adb工具箱中输入adb reboot edl可以重启到9008
echo 只要在给设备重启指令后几秒听到设备插入的音效并且驱动安装成功了那么
echo 只要没有在进行刷机操作的时候突然断开连接就基本不会有问题
echo 祝你好运！
echo ----------------------------页码 2/2----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 全部加载完毕，暂停。
)
echo 按任意键返回上级......
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 返回上一级......
)
goto 基础知识
:安装第三方
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了基础知识板块（1）中的关于安装第三方板块（2）。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于安装第三方文本第1页......
)
echo -----------------------------关于安装第三方---------------------------
echo 这里的文案是给没有root的用户看的
echo 首先，我们应该知道什么才是第三方软件
echo 第三方软件并不是小天才开发的，而是其他开发者
echo 适用安卓系统的安装包的文件后缀是apk（不是exe！！！！）
echo 那么如果你现在手上有一个安装包了，就可以开始操作了
echo 在手表上安装安装第三方，首先要了解到一条ADB指令:
echo "adb push <电脑上的路径> <手表上的路径>"
echo 注：引号不要输进去
echo 这个指令可以把电脑上的文件用ADB传输到手表里
echo 既然要在手表上安装第三方，就当然要把安装包传输到手表里了
echo 但是小天才肯定不会直接让你用这条指令的，所以我们应该先解开push锁
echo 方法如下：
echo 确定手表不是最新版本（如果是，可以下载降级文件降级）；
echo 将手表连接至电脑后，在adb工具箱中以下命令：
echo "adb shell am start com.qualcomm.qti.qmmi/.framework.MainActivity"
echo 输入完按下回车，手表上会出现一个灰色页面，那个是自检软件
echo 按下右下角的重启 按钮，往下划屏幕找到 重启到QMMI （不要点别的，别问我怎么知道的）
echo 勾选后再往下翻，按确定；手表会重启一次回到这个页面；
echo 同样按右下角的 重启按钮，往下划屏幕找到重启至正常模式，勾选后再往下翻，按确定；
echo 重启完后，就可以正常使用adb push指令了
echo （按任意键查看下一页）
echo ---------------------------页码 1/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于安装第三方文本第2页......
)
echo 解开push锁后我们就应该把APK文件传输进手表里
echo 把要安装的APK文件重命名为数字或字母（不要有汉字）并记下来
echo 用前面学到的adb push指令把它传进手表的内部存储根目录：/sdcard里
echo 这里的指令示例是C盘中的1.apk
echo "adb push C:\1.apk /sdcard"
echo 在输入安装包在电脑上的路径时可以拖载，会自动识别目录
echo 如果输出是这样的（只是示例，数字和名称会变化）：
echo "C:\1.apk : 1 file pushed, 0 skipped. 1.4 MB/s (1919810 bytes in 1.145s)"
echo 就算成功了
echo 如果遇到别的输出，比如以couldn't read from device结尾就是没解push锁
echo 如果已经解过了就可能是版本太高了，可以试着重启或者降级
echo 或者illegal byte sequence或者Is a directory就是要把文件
echo 命名成中文
echo 其他的方法，一样，重启或者降级都可以
echo 总之，如果成功了，就可以进行下一步——安装了
echo （按任意键查看下一页）
echo ---------------------------页码 2/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于安装第三方文本第3页......
)
echo 安装的方法有一点点难以理解，但只要愿意学就还是能学会的
echo 第一步：在ADB工具箱里面输入adb shell并回车打开设备终端
echo 一般来说，输出大概是这样的
echo "D:\编程\小天才破解\工具箱\ADB工具包>adb shell"
echo "msm8937_32go_i25:/ $（在root之后也可能是#）"
echo 接下来不要断开手表的连接，输入下一行指令:
echo "pm install-create"
echo 这条指令的作用是创建一个安装进程
echo 没问题的话输出大概会是这个：
echo "Success: created install session [1194908162]"（友情提示：方括号里的数字会变）
echo 如果输出了一大堆不知道什么东西，就是要降级了
echo 如果没问题的话，记下方括号里的数字就能开始下一步了
echo 再输入一条指令：
echo "pm install-write <方括号里的数字> <随便输的软件包名> <安装包在手表里的路径>"
echo 这里的示例承接上一页的指令，输出一般是:
echo "msm8937_32go_i25:/ # pm install-write 1194908162 com.sb /sdcard/1.apk"
echo "Success: streamed 1919810 bytes"
echo 如果出现的是
echo "Error: failed to write; /sdcard/1.apk (No such file or directory)"
echo 就是文件不存在，再重新把安装包塞进手表里一次就行
echo 如果到了这里还没有问题，那就可以进行最后一步了
echo （按任意键查看下一页）
echo ---------------------------页码 3/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于安装第三方文本第4页......
)
echo 最后一步，输入指令:
echo "pm install-commit <方括号里面的数字>"
echo 如果输出Failure，有两种可能:
echo 1.软件不支持在手表上下载
echo 2.以files still open结尾，文件还正在被占用，可以再试一次安装的步骤
echo 那么如果输出Success呢？恭喜你，你成功了
echo 但是现在安装在手表上的软件还不能直接打开，会提示非法安装
echo 要用同样的方法下载一个小天才启动器
echo 可以在网络上搜索，进阶玩家可以修改软件包名为com.xtc.healthcode.gd，就不会有这个提示了
echo 祝你好运！
echo ---------------------------页码 4/4-----------------------------------
echo 按任意键返回上级...
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 全部加载完成，暂停。
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 返回上一级......
)
goto 基础知识
:关于root
echo 关于root......可能需要一定的知识基础，如果没有的话不建议root
echo root有一定的风险，如果你没听说过变砖和救砖的话，这里就粗略地介绍一下吧
echo 需要再介绍一次吗？（yes为是，no为否，字母全部小写，默认为是）
set %input% == null
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
)
set /p input=你的选择:
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[!input!]。
)
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == no (goto root第二版)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于变砖和救砖......
)
echo 那么就大概介绍一下吧
echo ---------------------------变砖和救砖---------------------------------
echo 首先，“变砖”讲的简单一点就是无法正常开机（例如黑屏和反复重启）
echo 这种情况下我们是没法正常操作手表的，所以想让手表能正常开机，就需要救砖
echo 救砖一般会用到镊子一类能短接的导体
echo 在手表的sim（为什么我输入法的第一个待选项是司马）卡槽里面有两个金属短接触点
echo 有的型号有很多触点，具体是哪两个可以在网上搜索或者求助
echo 一般使用镊子连接两个短接触点就可以让设备能被识别为9008设备
echo 但有时需要在开机过程中短接才能被识别，所以如果不能识别出来的话可以试着一直按着电源键
echo 这时就需要打开降级用的程序并点击开始按钮，等待开始降级
echo 降级完成后，手表就能正常使用了
echo 救砖后一般会清除所有数据，所以经常刷机的话建议定期备份数据
echo （按任意键查看下一页）
echo ---------------------------页码 1/1-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停.......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 继续.......
)
:root第二版
echo 那么不废话了，开始教学
echo 但是，注意！！！！！
if "%noFlashLight%" == "true" (goto root第三版)
:闪烁
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 使屏幕闪烁.......
)
color 47
busybox sleep 0.04
color 74
busybox sleep 0.04
color 47
busybox sleep 0.04
color 74
busybox sleep 0.04
color %defaultcolor%
:root第三版
busybox printf  "\033[1;40;37m这个方法只适用于\033[0m"
busybox printf  "\033[1;47;31mZ6巅峰版及以上的机型!!!\033[0m"
busybox printf "\033[1;40;37m(反正我在Z5试了就变成砖头了)\033[0m\n"
echo 所以，如果，如果，如果，你的手表的机型是Z6或者Z6以下，不要使用这个方法
echo 还要继续吗？（yes为是，no为否，默认为否）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入.......
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
echo ----------------------------------------------------------------------
if %input% == yes (
	goto root第三版
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[!input!]，将会返回上一级......
)
echo 那么，按任意键返回主页面......
pause >nul
goto 选择器
:root第三版
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[!input!]，将会继续......
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于进行root文本第1页......
)
echo 那么，现在开始教学......
echo 首先，需要下载的文件如下:
echo 高通的刷机工具：QFIL（全称Qualcomm Flash Image Loader）
echo 和高版本的分区文件（后缀为MBN）（在这个文件夹里）
echo 下载后打开QFIL，并在确保驱动已经安装和数据线绝对稳定的情况下开始操作
echo 第一步:提取boot分区
echo 在ADB工具包中输入adb reboot edl，等待手表重启到9008；
echo 在qfil窗口左上角的Select Build Type处勾选Flat Build,
echo 并点击Select Programmer一栏右侧的Browse按钮，
echo 选择分区表文件，点击窗口顶上一栏的Tools，点击Partition Manager；
echo 在弹出的窗口点击ok，稍微等待几秒便会弹出另一个窗口；
echo 在列表里往下翻，找到boot，左键点击他所在的格子（一定要左键点击一次！！！）
echo 接着再右键点击一次，点击manage partition；
echo 点击弹出窗口中的read data，等待读取完成后在status窗口可以看到读取的文件的路径；
echo 找到那个文件（后缀应该是bin），记录下路径后面会要用到
echo 记录下路径后点击close，在上级窗口再点击一次close，手表将会开机；
echo （按任意键查看下一页）
echo ---------------------------页码 1/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停.......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于进行root文本第2页......
)
echo 在手表上安装Magisk（一个root管理器）和MT管理器（一个文件管理器）
echo 将读取到的bin文件传入手表，打开Magisk，点击“安装”；
echo 进入新窗口后点击“下一步”，不要点保留AVB；
echo 点击“选择并修补一个文件”，在接下来的页面点击使用选择完成操作；
echo 选择刚刚传输进手表里的文件；
echo 会进入一个新窗口，等待修补完成（出现Done即可）；
echo 修补完成后，将修补好的img文件（路径在输出框里）传输到电脑上；
echo 将img文件改名为boot.img，方便以后使用；
echo 创建一个文本文档，改名为misc.bin，其中的内容为：
echo boot-recovery
echo 编码为UTF-8；
echo 将boot.img和misc.bin准备好后，就可以准备开始刷入了
echo （按任意键查看下一页）
echo ---------------------------页码 2/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停.......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于进行root文本第3页......
)
echo 将手表重启到9008；
echo 在qfil窗口左上角的Select Build Type处勾选Flat Build,
echo 并点击Select Programmer一栏右侧的Browse按钮，
echo 选择分区表文件，点击窗口顶上一栏的Tools，点击Partition Manager；
echo 在弹出的窗口点击ok，稍微等待几秒便会弹出另一个窗口；
echo 在列表里往下翻，找到recovery，左键点击他所在的格子；
echo 接着再右键点击一次，点击manage partition；
echo 点击弹出窗口中的load image，选择之前的boot.img，等待刷入完成；
echo 刷入完成后点击close，在原来的列表中找到misc；
echo 左键点击他所在的格子，接着再右键点击一次，点击manage partition；
echo 点击弹出窗口中的load image，选择之前的misc.bin，等待刷入完成；
echo 再点击一次close，在列表中点击close，手表就会重启；
echo 重启完成如果能正常开机，打开Magisk，就可以管理你的root权限了
echo （按任意键查看下一页）
echo ---------------------------页码 3/4-----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 暂停.......
)
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 加载关于进行root文本第4页......
)
echo 那么接下来就是常见的问题了
echo 在Magisk里面界面显示不正常?更改分辨率或者DPI就可以了
echo 手表开不了机？超级恢复一次再重新试试
echo 怎么解除root？用页码3同样的方法，把原来的镜像分别刷回去
echo 为什么桌面反复重启？高版本不能改DPI，可以尝试恢复后改分辨率
echo 为什么微聊收不到消息？回复出厂版本后再重新升级可能有用
echo 那么就这些了，祝你好运！
echo ---------------------------页码 4/4-----------------------------------
echo 按任意键返回上级...
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 全部加载完成，暂停。
)
pause > nul
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 返回上一级......
)
goto 基础知识

:连接设备
cls
title 真的啥也不是啊的工具箱-连接设备
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）。
)
echo -----------------------------连接设备--------------------------------
echo 第一步，也是最最最最基本的一步，就是连接设备了
echo 要干些什么？
echo 1.进行有线连接
echo 2.进行无线连接
echo 3.查看当前连接的设备的在局域网中的ip地址
echo 4.有线转无线连接（电脑和手表在同一局域网）
echo 5.断开所有连接
echo 6.检测设备连接状态
set input=null
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重置变量ip为unknown......
)
set ip=unknown
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 选择器)
if "%input%"=="1" (goto 有线连接)
if "%input%"=="2"  (goto 无线连接)
if "%input%"=="3"  (goto 查看ip地址)
if "%input%"=="4"  (goto 有线转无线)
if "%input%"=="5"  (goto 断开所有连接)
if "%input%"=="6"  (goto 检查连接)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 连接设备
:有线连接
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的进行有线连接（1）。
)
echo 请将手表连接至电脑，再按任意键继续
pause > nul
echo 断开当前所有连接......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 断开当前所有连接......
)
adb disconnect
echo.
echo 重启adb服务......
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m关闭adb服务......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 关闭ADB服务（此行以下的adb进程PID将不会更新）......
)
adb kill-server 2>cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!] adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m启动adb服务......\033[0m\n"
)
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 开启ADB服务......
)
adb start-server 2>cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo.
echo 完成！
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成！
)
echo.
echo 已将adb服务重启，以下是已经连接的设备：
echo.
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 列举当前所有设备......
)
adb devices -l >cache\command_output.txt
set connected_device_num=0
for /f "usebackq skip=1 delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set /a connected_device_num+=1
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if "!connected_device_num!"=="0" (echo （暂无）)
echo （共计!connected_device_num!个设备）
echo.
echo 可以到检测设备功能里检测设备的连接情况
echo （按任意键返回菜单）
pause > nul
goto 连接设备
:无线连接
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的进行无线连接（2）。
)
set /p adbip= < data\defaultsettings_batversion\wireless_adb_ip.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37madbip 设置为 [%%s] .\033[0m\n" "%adbip%"
)
set ip=null
if  "%adbip%"=="unknown " (
	goto 首次使用
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测到上一次使用过的ip：%adbip%，询问是否使用

)
echo 上一次连接的ip和端口：%adbip%
echo 要使用这个ip或者别的？
echo （如果要使用别的输入在这里，使用上一次的留空即可）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
)
set ip=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mip 设置为 [%%s] .\033[0m\n" "%ip%"
)
set /p ip=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mip 设置为 [%%s] .\033[0m\n" "%ip%"
)
if %ip% == 0 (goto 连接设备)
if "%ip%"=="null" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户没有输入，将使用上一次的ip。
	)
	echo 连接到%adbip%......
	adb connect %adbip% >cache\command_output.txt
	PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
	del cache\command_output.txt
	ren cache\command_output_encoded.txt command_output.txt
	for /f "usebackq delims=" %%i in (`type cache\command_output.txt`) do (
		echo %%i
		set connect_result=%%i
		if "%logging%"=="true" (
			if %log_level% GEQ 1 (
				set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
				echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
			)
		)
	)
) else (
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[!ip!]，将会使用本次输入的ip。
	)
	echo 连接到%ip%......
	echo %ip% > data\defaultsettings_batversion\wireless_adb_ip.txt
	adb connect %ip% >cache\command_output.txt
	PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
	del cache\command_output.txt
	ren cache\command_output_encoded.txt command_output.txt
	busybox sleep 0.5
	for /f "usebackq delims=" %%i in (`type cache\command_output.txt`) do (
		echo %%i
		set connect_result=%%i
		if "%logging%"=="true" (
			if %log_level% GEQ 1 (
				set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
				echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
			)
		)
	)
)
goto 连接完成
:首次使用
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 本次为首次使用该功能，将会请求用户输入ip。
)
echo 请输入手表adb开启的ip和端口（如127.0.0.1:5555）
echo 注意：冒号必须是英文的
set ip=127.0.0.1:5555
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mip 设置为 [%%s] .\033[0m\n" "%ip%"
)
set /p ip=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mip 设置为 [%%s] .\033[0m\n" "%ip%"
)
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 用户输入了[!input!]，将这个输入保存到data\defaultsettings_batversion\wireless_adb_ip.txt。
)
echo %ip% > data\defaultsettings_batversion\wireless_adb_ip.txt
echo 连接到%ip%......
adb connect %ip% >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
busybox sleep 1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set connect_result=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
:连接完成
if "%connect_result:~0,6%"=="cannot" (
	echo 连接失败...... 
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进行无线连接失败了......
	)
) else ( 
	echo 完成！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 连接成功！
	)
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 已执行完成，暂停。
)
echo （按任意键返回菜单）
pause > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 返回上一级......
)
goto 连接设备
:查看ip地址
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的查看ip地址（3）。
)
echo 等待设备连接......
set a=0
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 查看设备wlan0的信息......
)
for /f "usebackq tokens=1-2 delims=:" %%i in (`adb wait-for-device shell ifconfig wlan0`) do (
	set /a a+=1
	if "!a!"=="2" (
		set splitip=%%j
	)	
)
for /f "usebackq tokens=1-2 delims= " %%i in ('!splitip!') do (
	set splitip=%%i
)
adb shell ifconfig wlan0 >cache\command_output.txt
echo 详细输出：
echo ---------------------------------------------------------
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msplitip 设置为 [%%s] .\033[0m\n" "%splitip%"
)
for /f "usebackq tokens=1-2 delims= " %%i in (`echo %splitip%`) do set spiltip=%%i
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msplitip 设置为 [%%s] .\033[0m\n" "%splitip%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取到的ip：%splitip%
)
echo ---------------------------------------------------------
if !a! LEQ 6 (
	echo 当前设备没有连接到局域网......（按任意键返回菜单）& pause > nul & goto 连接设备
) else (
	echo 当前设备在局域网中的ip：[%spiltip%]
)
set splitip=读取失败
echo （按任意键返回菜单）
pause > nul
goto 连接设备
:有线转无线
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的进行无线连接（4）。
)
echo 等待设备连接......
adb wait-for-device devices > nul
echo 读取设备当前的ip地址......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取设备的ip地址......
)
adb shell ifconfig wlan0 >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
set a=0
for /f "usebackq tokens=1-2 delims=:" %%i in (`adb wait-for-device shell ifconfig wlan0`) do (
	set /a a+=1
	if "!a!"=="2" (
		set spiltip=%%j
	)	
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mspiltip 设置为 [%%s] .\033[0m\n" "%spiltip%"
)
for /f "usebackq tokens=1-2 delims= " %%i in (`echo %spiltip%`) do set spiltip=%%i
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mspiltip 设置为 [%%s] .\033[0m\n" "%spiltip%"
)
if !a! LEQ 6 (
	echo 当前设备没有连接到局域网......（按任意键返回菜单）& pause > nul & goto 连接设备
) else (
	echo 当前设备在局域网中的ip：[%spiltip%]
)
echo.
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重启手表端口5555。
)
echo 将手表的adb服务重启至端口5555......
adb tcpip 5555 >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo.
echo 断开所有连接......
adb disconnect
echo.
echo 连接至%spiltip%:5555......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 连接至%spiltip%:5555......
)
adb connect %spiltip%:5555 >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo.
echo 完成！
echo 如果成功了（出现connected to......）就可以断开手表的有线连接了
echo （按任意键返回菜单）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 执行完成，暂停。
)
pause > nul
goto 连接设备
:断开所有连接
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的断开所有连接（5）。
)
echo 断开所有连接......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 断开所有连接......
)
adb disconnect >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo 完成！
echo （按任意键返回菜单）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 执行完成，暂停。
)
pause > nul
goto 连接设备
:检查连接
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了连接与检测设备板块（2）中的检测连接状态（6）。
)
cls
title 真的啥也不是啊的工具箱-检测设备
echo -----------------------------检测设备--------------------------------
echo 将在2秒后检测设备......
busybox sleep 2
echo.
echo.
echo.
echo -----------------------------adb连接---------------------------------
echo 已连接的设备列表（显示详细信息）：
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 显示adb设备列表......
)
adb devices -l >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
set device-state=none
for /f "usebackq delims= " %%i in (`adb get-state`) do set device-state=%%i 
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37mdevice-state 设置为 [%%s] .\033[0m\n" "%device-state%"
)
if "%device-state%"=="device " (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备连接正常！
	)
	echo 设备已经正常连接
	echo ADB可以正常使用了！
	echo ----------------------------------------------------------------------
	goto adb检测状态完成
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备连接失败......
)
echo.
echo 设备没有成功连接......出现了一些问题？
echo 解决方法：
echo.
echo 	输出 error: no devices/emulators found - 没有找到设备
echo 		没有打开ADB：拨号输入*#0769651#*
echo 		驱动有问题：装个驱动
echo			数据线有问题：换一根
echo.
echo 	输出 error: device offline                   - 设备离线
echo 		设备离线：把手表线拔掉重插
echo.
echo 	输出 error: more than one device/emulator      - 多于一个设备
echo			只能连接一个设备
echo.
echo 	输出 error: device unauthorized              - 设备没授权
echo 		重启一下
echo.
echo ----------------------------------------------------------------------
echo （按任意键继续）
pause > nul
:adb检测状态完成
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测高通设备......
)
echo.
echo.
echo.
echo ---------------------------高通设备连接-------------------------------
set device1=none
set device2=none
lsusb >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo  [!date_time!] [!date_time!] lsusb.exe[已忽略] lsusb输出（检测的设备）：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-5 delims="  %%i in (`lsusb`) do echo 寻找到的设备：& echo. & echo %%i & echo.
for /f "usebackq tokens=1-5  delims= " %%i in (`lsusb`) do set device1=%%k & set device2=%%l
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37mdevice1 设置为 [%%s] .\033[0m\n" "%device1%"
)
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37mdevice2 设置为 [%%s] .\033[0m\n" "%device2%"
)
if "%device1%"=="MDM " (		
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 目前应该是在正常模式，没什么问题
	)
	echo 检测到了按空格分隔的字节3是MDM，应该是在正常模式而且驱动没有问题了
	goto 高通检测设备完成
)
if "%device1%"=="QDLoader " (
	if "%device2%"=="9008" (
		echo 检测到第3，4个词是QDLoader 9008，应该是在9008模式，没什么别的问题了
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 目前应该是在9008模式，没什么问题
		)
		goto 高通检测设备完成
	)
	echo 检测到第3个词是QDLoader，但不是9008模式，变成砖头了？
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 这不对啊......砖头？
	)
	goto 高通检测设备完成
)
echo 没有检测到高通的设备，驱动出问题/没有成功连接？
:高通检测设备完成
echo ----------------------------------------------------------------------
echo 完成！（按任意键返回菜单）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 全部执行完成，暂停。
)
pause > nul
goto 连接设备


:安装应用
cls
title 真的啥也不是啊的工具箱-安装应用
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入/回到了安装应用板块（3）。
)
echo -----------------------------安装应用---------------------------------
echo 请确定你已经解开了push锁（详情见功能6-3）！
echo 接下来这个脚本会循环执行，除非输入数字0
echo 请输入安装包所在的路径或者把安装包拖进这个窗口
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
)
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=路径:
if "%input: =%"=="0" (goto 选择器)
::%input: =%就是把input变量里面的所有空格去掉
echo.
echo 将文件复制到此文件夹......
copy %input% cache\1.apk  > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!] script_batversion.bat[%main_script_PID:~0,-1%] Windows命令：%%i  >>data\log\log_%log_number%.log
		)
	)
)	
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成，返回值：%errorlevel%
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m完成，返回值: %%s\033[0m\n" "%errorlevel%"
)
if "%errorlevel%"=="4" (echo 写文件时出现了错误......盘满了？ & pause > nul & goto 安装应用)
if "%errorlevel%"=="3" (echo 预置的错误终止了操作...... & pause > nul & goto 安装应用)
if "%errorlevel%"=="2" (echo 你通过ctrl+c终止了操作...... & pause > nul & goto 安装应用)
if "%errorlevel%"=="1" (echo 未找到此文件...... & pause > nul & goto 安装应用)
if "%errorlevel%"=="0" (echo 完成！（1/5）& echo. & echo 将文件传输进手表......)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m将文件1.apk传输进入手表......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将文件传输进手表......
)
echo 等待设备连接......
adb wait-for-device devices > nul
echo 已连接设备，开始传输......
adb push cache\1.apk /sdcard > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output1=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m传输完成，输出储存在变量 output1 .\033[0m\n"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m正在删除原1.apk......\033[0m\n"
)
if "%logging%"=="true" (
	
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 删除原文件......
)
del cache\1.apk > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!] script_batversion.bat[%main_script_PID:~0,-1%] Windows命令：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo 完成！（2/5）
echo.
echo 已找到设备，开始安装......
set tries=0
echo 下一步：创建安装进程
:创建安装进程
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 创建安装进程......
)
set sessionID=null
echo pm install-create > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
::人麻了，直接adb shell接命令根本没有输出，你要我怎么玩
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output2=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-5 delims= " %%i in (`echo %output2%`)  do set sessionID=%%m
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m创建完成，从输出中提取安装进程编号......\033[0m\n"
)
echo 读取到的进程编号:%sessionID%
if "%sessionID%"=="" (
	set /a tries+=1
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取进程编号失败（!tries!/3）......
	)
	if %tries% LSS 3 echo 读取进程编号失败......&echo 将在2秒后重新尝试（%tries%/3）& busybox sleep 2 & echo. & goto 创建安装进程
	if "%logging%"=="true" (
		
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取进程编号失败（!tries!/3），请求用户手动操作......
	)
	echo 这次没有读取到进程编号......（可能是因为没开串口）
	echo 接下来需要你动手操作了
	echo 请在接下来出现的对话框里输入pm install-create并回车，再输入exit并回车来继续操作
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo ------------------------------------
	adb shell
	echo.
	echo ------------------------------------
	echo 在输入pm install-create并回车的时候应该会有输出，其中应该有一个方括号括起来的数
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
	)
	set /p sessionID=请输入这个数：
	goto 读取安装包
)
echo 完成！(3/5)
for /f "usebackq delims=[]" %%i in (`echo %sessionID%`) do set sessionID=%%i
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成，进程编号为%sessionID%。
)
:读取安装包
echo.
echo 下一步：读取安装包
echo 以进程编号%sessionID%安装......
set output3=null
echo pm install-write %sessionID% com.justnothing /sdcard/1.apk > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output3=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-4 delims= " %%i in (`echo %output3%`) do set streamedBytes=%%k
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstreamedBytes 设置为 [%%s] .\033[0m\n" "%streamedBytes%"
)
if "!output3:~0,5!"=="Error" (
	echo 出错了，上面是原因
	echo 注：failed to write很大概率是空间不够了
	echo （按任意键返回上一级）
	pause > nul
	goto 安装应用
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取完成。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m创建完成，输出储存在变量 output2 .\033[0m\n"
)
echo 完成！(4/5)
echo.
echo 下一步：确认安装
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 确认安装......
)
set install_failure_reason=null
echo pm install-commit %sessionID% > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
echo -----------------------------------------------------------------------------
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set install_failure_reason=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if !tries! GEQ 3 ( 
	echo 安装结果未知......请将串口打开后再使用这个功能吧
) else (
	if "!install_failure_reason!"=="Success" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装成功！
		)
		echo 				安装成功！
	) else (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装应用失败......
		)
		echo 				安装失败！
		echo 详细原因如下：
		echo.
		echo !install_failure_reason!
		echo.
		set install_failure_reason_in_words=nnulll
		for /f "usebackq tokens=2 delims= " %%i in ('%install_failure_reason%') do set install_failure_reason_in_words=%%i
		set install_failure_reason_in_words=!install_failure_reason_in_words:~0,-1!
		set install_failure_reason_in_words=!install_failure_reason_in_words:~1,2147483647!
		if not "!install_failure_reason_in_words!"=="null" (
			echo 可能的错误原因：
			for /f "usebackq tokens=1-2 delims='='" %%i in (data\install_fail_reason.txt) do (
				if "!install_failure_reason_in_words!"=="%%i" cecho 	%%j{\n}
			)
		)
	)
)
echo -----------------------------------------------------------------------------
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m删除手表中的1.apk......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 删除手表中的1.apk......
)
adb shell rm -r /sdcard/1.apk >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set output2=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (	
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo.
echo 完成！（5/5）
echo （按任意键继续）
pause > nul
goto 安装应用



:刷机工具箱
cls
title 真的啥也不是啊的工具箱-刷机工具箱
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了刷机工具箱板块（4）。
)
echo -----------------------------刷机工具箱--------------------------------
echo 刷机啊，讲究的就是一个玄学（bushi）
echo 在刷机中不要断开连接，不然就得救砖了（方法在1-3，较粗略，建议询问大佬）
echo 除了功能2外其他的功能都不建议用，因为我主攻adb，刷机技术很烂的
echo 第一个勉强可以，因为用了也不会炸，但第三个还是算了
echo ---------------------为了防止看不清增加的分割线----------------------
echo 要进行什么操作？
echo 1.进行分区提取（非常不靠谱，但试一下也不会炸）
echo 2.尝试进行root（目前只有部分版本经过测试）
echo 3.尝试使用备份救砖（估计也不是很靠谱）
set input=null
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == 0  (goto 选择器)
if %input% == 1  (goto 提取分区)
if %input% == 2  (goto 小天才进行一键root)
if %input% == 3  (echo 还没开发，因为怕炸（按任意键返回菜单）&pause > nul&goto 刷机工具箱)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 刷机工具箱

:提取分区
echo 该功能需要将设备重启到9008模式。
echo 在不能确定数据线绝对稳定的情况下，不建议使用此功能。
echo 要继续吗？（yes继续，其他取消）
set input=null
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if not "!input!"=="yes" (
	echo 已取消......（按任意键返回菜单）
	pause >nul
	goto 刷机工具箱
)
:刷机工具箱-检测设备
adb reboot edl
echo 等待3秒后开始检测设备......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 3秒后寻找设备......
)
busybox sleep 3
set device1=none
set device2=none
lsusb > cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo 寻找到的设备：%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  lsusb.exe[已忽略] 检测到的设备：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-5  delims= " %%i in (`lsusb`) do set device1=%%k & set device2=%%l
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdevice1 设置为 [%%s] .\033[0m\n" "%device1%"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdevice2 设置为 [%%s] .\033[0m\n" "%device2%"
)
if "%device1%"=="MDM " (	
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备仍然处于正常模式，将会再次重启到9008......
	)
	echo 找到了，但还处于正常模式
	echo 将会把设备重启到9008......
	echo 提示:如果卡在这里可以把手表拔掉重新插一次/长按电源键重启
	adb wait-for-device reboot edl > nul
	echo 完成！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成，重新寻找设备......
	)
	goto 刷机工具箱-检测设备
)
if "%device1%"=="QDLoader " (
	if "%device2%"=="9008" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备寻找完成！
		)
		goto 刷机工具箱-检测设备完成
	)
)
echo 貌似并没有找到......（按任意键重试）& pause>nul & echo. & goto 刷机工具箱-检测设备
:刷机工具箱-检测设备完成
echo 完成！
set portNum=null
busybox sleep 0.5
for /f tokens^=3^,4^,5^ delims^=^(^)^  %%i in ('lsusb') do (
	if /I "%%i"=="QDLoader" (
		if "%%j"=="9008" (
			set "portNum=%%k"
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mportNum 设置为 [%%s] .\033[0m\n" "%portNum%"
)
if "%portNum%"=="null" echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 刷机工具箱-检测设备
if "%portNum%"==" " echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 刷机工具箱-检测设备
if "%portNum%"=="" echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 刷机工具箱-检测设备
echo 寻找到的端口号: %portNum% .
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 端口号寻找完成，为%portNum%.
)

:备份分区-写入内核
echo 向\\.\%portNum%发送烧录内核：%cd%\firmware\root\prog_emmc_firehose_8937_ddr_hisen.mbn
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 发送分区表文件.......
)
busybox sleep 2
echo 命令已下达完成，等待中......
QSaharaServer -s 13:firmware\root\prog_emmc_firehose_8937_ddr_hisen.mbn -p \\.\%portNum% >cache\command_output.txt
echo --------------------------输出--------------------------
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  QSaharaserver.exe[已忽略] 程序输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo.
for /f "usebackq delims=" %%i in (`findstr /C:"ERROR" cache\command_output.txt`) do set error_reason=%%i
if "!error_reason!"=="" (
	echo 发送完成！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 发送完成！
	)
) else (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 分区表发送失败......
	)
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 可能的错误原因：%error_reason%
	)
	echo 出错了！详细信息如下：
	echo.
	echo %error_reason%
	echo.
	echo 可以把输出复制给开发者
	echo 按任意键重试......
	pause > nul
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重试......
	)
	echo.
	echo.
	goto 备份分区-写入内核
)
echo 终于，终于算是成功了！！（3秒后继续）
busybox sleep 3

:提取分区-用户界面
cls
title 真的啥也不是啊的工具箱-刷机工具箱
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了刷机工具箱板块（4）。
)
echo -----------------------------提取分区--------------------------------
echo 某个人几乎一年搞坏两个手表，不说了，我爆炸
lsusb > cache\command_output.txt
set device_name=null
set /p device_name= < cache\command_output.txt
echo 当前连接的设备：[!device_name!]
for /f tokens^=3^,4^,5^ delims^=^(^)^  %%i in ('lsusb') do (
	if /I "%%i"=="QDLoader" (
		if "%%j"=="9008" (
			goto 提取分区-设备仍连接
		)
	)
)
echo 设备断开了连接/离开了9008模式......将会返回上级菜单（按任意键继续）
pause
goto 刷机工具箱
:提取分区-设备仍连接
echo 要试着备份哪一个分区？（选快点，手表过会就重启了）
echo 1.boot分区（刷烂了说不定能救一下）
echo 2.recovery分区（虽然我也不知道有什么用）
echo 3.自定义分区（非常非常不建议用，这会让我头大）
echo 4.回到正常模式（这会使我解脱）
set input=null
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 选择器)
if "%input%"=="1"  (goto 提取boot分区)
if "%input%"=="2"  (echo 要不还是算了......没啥把握（按任意键返回菜单）&pause>nul&goto 提取分区-用户界面)
if "%input%"== "3"  (echo 这个是真的做不到，怕把手表炸了（按任意键返回菜单）&pause>nul&goto 提取分区-用户界面)
if "%input%"=="4"  (
	echo 执行命令......
	busybox sleep 1
	fh_loader --port=\\.\%portNum% --noprompt --reset > nul
	echo 完成，但需要等一小会......
	busybox sleep 5
	echo 好了！（按任意键返回菜单）
	pause > nul
	goto 提取分区-用户界面
)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 提取分区-用户界面

:提取boot分区
echo 尝试提取boot分区......（说白了就是1356032往后面65536个扇区，我都不知道对不对）
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
echo 将会保存到firmware\image_backups\boot_image_backup_%save_name%.bin......
busybox sleep 2
fh_loader --port=\\.\%portNum% --convertprogram2read --search_path="%~dp0firmware\image_backups" --sendimage=firmware\image_backups\boot_image_backup_%save_name%.bin --start_sector=1356032 --lun=0 --num_sectors=65536 --noprompt --showpercentagecomplete --zlpawarehost=1 --memoryname=emmc >cache\command_output.txt
echo --------------------------输出--------------------------
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  fh_loader.exe[已忽略] 程序输出："%%i"  >>data\log\log_%log_number%.log
		)
	)
)
type cache\command_output.txt
echo --------------------------------------------------------
echo.
set error_reason=null
for /f "usebackq delims=" %%i in (`findstr /C:"ERROR" cache\command_output.txt`) do set error_reason=%%i
if "!error_reason!"=="null" (
	echo 完成！（按任意键返菜单）
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 提取完成！
	)
	pause > nul
	goto 提取分区-用户界面
) else (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 镜像备份失败......
	)
	echo 出错了！详细信息如下：
	echo.
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 可能的错误原因：%error_reason%
	)
	echo %error_reason%
	echo.
	echo 可以把输出复制给开发者，或者在port_trace.txt查看完整日志
	echo 按任意键退出......
	pause > nul
	echo.
	echo.
	goto 提取分区-用户界面
)


:小天才进行一键root
cls
title 真的啥也不是啊的工具箱-进行root
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 进入了刷机工具箱（4）中的一键root板块（2）。
)
echo ------------------------------进行root--------------------------------
echo 等待设备连接......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测设备......
)
for /f "usebackq delims=" %%i in (`adb wait-for-device shell getprop ro.product.model`) do set modelName=%%i
for /f "usebackq delims=" %%i in (`adb wait-for-device shell getprop ro.product.current.softversion`) do set softwareVersion=%%i
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测到的设备名：%modelName%-%softwareVersion%。
)
echo ----------------------注意！！！！！----------------------------
if "%noFlashLight%" == "true" (goto root进行第一版)
:闪烁
color 47
busybox sleep 0.04
color 74
busybox sleep 0.04
color 47
busybox sleep 0.04
color 74
busybox sleep 0.04
color 07
color %defaultcolor%
:root进行第一版
busybox printf "\033[1;47;31m请确定你的手表处于以下版本！！！ \nZ6_DFB-1.4.2或2.3.0\nZ7-1.7.2或2.0.0\nZ7A-1.4.0\nZ8-2.2.1\033[0m\n"
echo 当前连接的设备为：%modelName%-%softwareVersion%
echo 手表最好是刚降完级并且没有插卡，处于未绑定状态的，不然很难搞
echo 如果看到型号和版本号没加载出来或者有问题不要开始！！
if not "%modelName%-%softwareVersion%"=="Z7-1.7.2" (
	if not "%modelName%-%softwareVersion%"=="Z7A-1.4.0" (
		goto 检测开放版本号
	)
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 当前版本仍在测试......
)
busybox printf ">> 当前型号和版本号[%modelName%-%softwareVersion%]的一键root虽然已经开发完成，但"
busybox printf "\033[1;47;31m仍在测试\033[0m\n"
goto 型号版本号检测正确
:检测开放版本号
if not "%modelName%-%softwareVersion%"=="Z6_DFB-1.4.2" (
	if not "%modelName%-%softwareVersion%"=="Z6_DFB-2.3.0" (
		if not "%modelName%-%softwareVersion%"=="Z7-2.0.0" (
			if not "%modelName%-%softwareVersion%"=="Z8_SNB-2.2.1" (
				if not "%modelName%-%softwareVersion%"=="Z8-2.2.1" (
				goto 版本号不正常
			)
		)
	)
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 当前版本已经开放......
)
busybox printf "\033[1;40;37m>>当前型号和版本号[%modelName%-%softwareVersion%]已经开发完成并经过测试，但\033[0m"
busybox printf "\033[1;47;31m不敢保证一定会成功\033[0m\n"
goto 型号版本号检测正确
:版本号不正常
busybox printf "\033[1;47;31m>>当前版本号[%modelName%-%softwareVersion%]貌似不正确\033[0m\n"
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测到了未知版本，请求用户输入是否重新检测......
)
echo 要重新检测吗？（输入yes继续，其他为取消）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == yes (goto 进行root)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将会返回主界面，暂停。
)
echo 那么，按任意键返回主菜单......
pause > nul
goto 选择器
:型号版本号检测正确
echo 要继续吗？（输入yes继续，其他为取消）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 询问用户是否继续root......
)
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == yes (goto root进行第二版)
echo 那么，按任意键返回主菜单......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将会返回菜单，暂停。
)
pause > nul
goto 选择器
:root进行第二版
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 开始操作......
)
echo 那么我们开始......
cecho 记住，在整个操作过程中，除了要求操作的部分，{04}千万不要让手表与电脑断开连接！！！{%defaultcolor%}{\n}
busybox sleep 2
echo 将设备重启到9008......
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将设备重启到9008......
)
adb wait-for-device reboot edl >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set output2=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
title 真的啥也不是啊的工具箱-进行ROOT
:寻找设备
echo 等待3秒后开始检测设备......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 3秒后寻找设备......
)
busybox sleep 3
set device1=none
set device2=none
lsusb >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo 寻找到的设备：%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  lsusb.exe[已忽略] 检测到的设备：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-5  delims= " %%i in (`lsusb`) do set device1=%%k & set device2=%%l
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdevice1 设置为 [%%s] .\033[0m\n" "%device1%"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdevice2 设置为 [%%s] .\033[0m\n" "%device2%"
)
if "%device1%"=="MDM " (	
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备仍然处于正常模式，将会再次重启到9008......
	)
	echo 找到了，但还处于正常模式
	echo 将再次将手表重启到9008......
	echo 提示:如果卡在这里可以把手表拔掉重新插一次/长按电源键重启
	adb wait-for-device reboot edl > nul
	echo 完成！
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成，重新寻找设备......
	)
	goto 寻找设备
)
if "%device1%"=="QDLoader " (
	if "%device2%"=="9008" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 设备寻找完成！
		)
		goto root第四版
	)
)
echo 貌似并没有找到......（按任意键重试）& pause>nul & echo. & goto 寻找设备
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 并没有寻找到设备......按任意键重试
)
:root第四版
echo 完成！
set portNum=null
busybox sleep 0.5
for /f tokens^=3^,4^,5^ delims^=^(^)^  %%i in ('lsusb') do (
	if /I "%%i"=="QDLoader" (
		if "%%j"=="9008" (
			set "portNum=%%k"
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mportNum 设置为 [%%s] .\033[0m\n" "%portNum%"
)
if "%portNum%"=="null" echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 寻找设备
if "%portNum%"==" " echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 寻找设备
if "%portNum%"=="" echo 端口号读取失败......按任意键重试 & pause > nul & echo. & goto 寻找设备
echo 寻找到的端口号: %portNum% .（1/7）
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 端口号寻找完成，为%portNum%.
)
echo.
echo.
echo 等待设备就绪......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 等待2秒......
)
busybox sleep 2
:发送分区表文件
echo 向\\.\%portNum%发送分区表文件：%cd%\firmware\prog_emmc_firehose_8937_ddr_hisen.mbn
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 发送分区表文件.......
)
busybox sleep 2
echo 命令已下达完成，等待中......
QSaharaServer -s 13:firmware\prog_emmc_firehose_8937_ddr_hisen.mbn -p \\.\%portNum% >cache\command_output.txt
echo --------------------------输出--------------------------
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  QSaharaserver.exe[已忽略] 程序输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo.
for /f "usebackq delims=" %%i in (`findstr /C:"ERROR" cache\command_output.txt`) do set error_reason=%%i
if "!error_reason!"=="" (
	echo 发送完成！（1/7）
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 发送完成！
	)
) else (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 分区表发送失败......
	)
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 可能的错误原因：%error_reason%
	)
	echo 出错了！详细信息如下：
	echo.
	echo %error_reason%
	echo.
	echo 可以把输出复制给开发者
	echo 按任意键重试......
	pause > nul
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重试......
	)
	echo.
	echo.
	goto 发送分区表文件
)
echo 完成！
busybox sleep 2
echo 刷入镜像中......
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 刷入镜像（xml为firmware/%modelName%_%softwareVersion%.xml）.......
)
:发送镜像文件
echo 向\\.\%portNum%发送xml文件:firmware/%modelName%_%softwareVersion%.xml
busybox sleep 2
echo 等待中......
fh_loader --port=\\.\%portNum% --sendxml=%modelName%_%softwareVersion%.xml --search_path="%~dp0firmware" --noprompt --showpercentagecomplete --memoryname=eMMC --setactivepartition=0 --reset >cache\command_output.txt
echo --------------------------输出--------------------------
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  fh_loader.exe[已忽略] 程序输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
type cache\command_output.txt
echo --------------------------------------------------------
echo.
for /f "usebackq delims=" %%i in (`findstr /C:"ERROR" cache\command_output.txt`) do set error_reason=%%i
if "!error_reason!"=="" (
	echo 刷入完成！（2/7）
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 刷入完成！
	)
) else (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 镜像刷入失败......
	)
	echo 出错了！详细信息如下：
	echo.
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 可能的错误原因：%error_reason%
	)
	echo %error_reason%
	echo.
	echo 可以把输出复制给开发者，或者在port_trace.txt查看完整日志
	echo 按任意键重试......
	pause > nul
	echo.
	echo.
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 重试......
	)
	goto 发送镜像文件
)
echo.
echo.
busybox sleep 2
echo 等待设备启动......
if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 等待启动......
)
adb wait-for-device devices > nul
for /f "usebackq delims=" %%i in (`adb wait-for-device shell magisk -v`) do set magiskVersion=%%i
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mmagiskVersion 设置为 [%%s] .\033[0m\n" "%magiskVersion%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 检测到的MAGISK版本：%magiskVersion%
)
if "%magiskVersion%"=="23.0:MAGISK" (
	echo Magisk-23.0安装成功！（3/7）& echo. & echo.
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装成功！
	)

) else (
	if "%logging%"=="true" (
		call log.bat 3 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% magisk安装失败......
	)
	echo 出了点问题......打开开发者模式之后把输出复制发给开发者看看？ & pause > nul & goto 选择器
)
echo 继续等待启动（45秒，看到它已经完全开机了可以按任意键继续）......
if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 延迟四十五秒......
)
timeout 45
echo 安装Magisk......
set tries=0
:安装magisk管理器
echo 等待设备连接......
adb wait-for-device devices > nul
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装Magisk......
)
echo 开始安装......
echo Unknown > cache\command_output.txt
set install_result=null
echo --------------------------输出--------------------------
adb wait-for-device shell pm install magisk.apk  >cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set install_result=%%i
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] 程序输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
if "%install_result%"=="Success" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装成功！
	)
	echo 安装成功！（4/7）
	goto magisk管理器安装完成
) else ( 
	echo 出错了，错误原因：%install_result%
	set /a tries+=1
	echo 安装失败......（!tries!/3）
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% magisk安装失败......具体原因见窗口内（尝试次数!tries!\3）
	)
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 更换方案为三步法以安装magisk
	)
	if !tries! GEQ 3 goto 安装magisk管理器三步法方案
	echo 在3秒后重试......
	busybox sleep 3
	echo.
	goto 安装magisk管理器
)

:安装magisk管理器三步法方案
echo.
echo.
echo 尝试以"三步法"安装magisk......
echo 等待设备连接......
adb wait-for-device devices > nul
echo 已连接设备，开始传输......
adb push magisk.apk /sdcard >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output1=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m传输完成，输出储存在变量 output1 .\033[0m\n"
)
echo 完成！（2/5）
echo.
echo 已找到设备，开始安装......
set tries=0
echo 下一步：创建安装进程
:创建安装进程
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 创建安装进程......
)
set sessionID=null
echo pm install-create > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output2=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-5 delims= " %%i in (`echo %output2%`)  do set sessionID=%%m
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m创建完成，从输出中提取安装进程编号......\033[0m\n"
)
echo 读取到的进程编号:%sessionID%
if "%sessionID%"=="" (
	set /a tries+=1
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取进程编号失败（!tries!/3）......
	)
	if %tries% LSS 3 echo 读取进程编号失败......&echo 将在2秒后重新尝试（%tries%/3）& busybox sleep 2 & echo. & goto 创建安装进程
	if "%logging%"=="true" (
		call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取进程编号失败（!tries!/3），请求用户手动操作......
	)
	echo 这次没有读取到进程编号......（可能是因为没开串口）
	echo 接下来需要你动手操作了
	echo 请在接下来出现的对话框里输入pm install-create并回车，再输入exit并回车来继续操作
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo ------------------------------------
	adb shell
	echo.
	echo ------------------------------------
	echo 在输入pm install-create并回车的时候应该会有输出，其中应该有一个方括号括起来的数
	if "%logging%"=="true" (
		
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户输入......
	)
	set /p sessionID=请输入这个数：
	goto magisk管理器安装三步法-读取安装包
)
echo 完成！(3/5)
for /f "usebackq delims=[]" %%i in (`echo %sessionID%`) do set sessionID=%%i
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 完成，进程编号为%sessionID%。
)
:magisk管理器安装三步法-读取安装包
echo.
echo 下一步：读取安装包
echo 以进程编号%sessionID%安装......
set output3=null
echo pm install-write %sessionID% com.justnothing /sdcard/magisk.apk > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	set output3=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
for /f "usebackq tokens=1-4 delims= " %%i in (`echo %output3%`) do set streamedBytes=%%k
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstreamedBytes 设置为 [%%s] .\033[0m\n" "%streamedBytes%"
)
if "!output3:~0,5!"=="Error" (
	echo 出错了，上面是原因
	echo 注：failed to write很大概率是空间不够了
	echo （按任意键重试）
	pause > nul
	goto 安装magisk管理器三步法方案
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 读取完成。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m创建完成，输出储存在变量 output2 .\033[0m\n"
)
echo 完成！(4/5)
echo.
echo 下一步：确认安装
if "%logging%"=="true" (
	
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 确认安装......
)
set install_failure_reason=null
echo pm install-commit %sessionID% > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
echo -----------------------------------------------------------------------------
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set install_failure_reason=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
if !tries! GEQ 3 ( 
	echo 安装结果未知......
) else (
	if "!install_failure_reason!"=="Success" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装成功！
		)
		echo 				安装成功！
		echo -----------------------------------------------------------------------------
		goto magisk管理器安装完成
	) else (
		if "%logging%"=="true" (
			call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 安装失败......
		)
		echo 				安装失败！
		echo 详细原因如下：
		echo.
		echo !install_failure_reason!
		echo.
		set install_failure_reason_in_words=nnulll
		for /f "usebackq tokens=2 delims= " %%i in ('%install_failure_reason%') do set install_failure_reason_in_words=%%i
		set install_failure_reason_in_words=!install_failure_reason_in_words:~0,-1!
		set install_failure_reason_in_words=!install_failure_reason_in_words:~1,2147483647!
		if not "!install_failure_reason_in_words!"=="null" (
			if "%logging%"=="true" (
				call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 失败的原因：[!install_failure_reason_in_words!]
			)
			echo 可能的错误原因：
			for /f "usebackq tokens=1-2 delims='='" %%i in (data\install_fail_reason.txt) do (
				if "!install_failure_reason_in_words!"=="%%i" cecho 	%%j{\n}
			)
		echo -----------------------------------------------------------------------------
		)
	)
)
if "!install_failure_reason_in_words!"=="INSTALL_FAILED_ALREADY_EXISTS" (
	if "%logging%"=="true" (
		call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 已经安装，将会忽略。
	)
	echo magisk已经安装，忽略。
	goto magisk管理器安装完成
)
if "!install_failure_reason_in_words!"=="INSTALL_FAILED_VERSION_DOWNGRADE" (
		if "%logging%"=="true" (
			call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% Magisk管理器已经安装更高版本，将会卸载它......
		)
	echo Magisk已经安装更高版本，将会卸载它......
	echo pm uninstall --user 0 com.topjohnwu.magisk > cache\running_shell_command.txt
	adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
	echo 重试......
	goto 安装magisk管理器三步法方案
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m删除手表中的magisk.apk......\033[0m\n"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 删除手表中的magisk.apk......
)
adb shell rm -r /sdcard/magisk.apk >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set output2=%%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo.
echo 安装失败，按任意键重试......（5/5）
pause > nul
goto 安装magisk管理器三步法方案

:magisk管理器安装完成
echo 完成！（5/5）
echo.
echo.
echo 将改版本号模块传输进手表......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将改版本号模块传输进手表......
)
adb push module.zip /sdcard/ >cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo 将屏幕密度设置为160......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将屏幕密度设置为160......
)
adb shell wm density 160 2>cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo 成功！（5/7）
echo.
echo.
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 请求用户将magisk设置为始终响应......
)
echo 在进行接下来的操作以前，需要你帮忙操作一下
echo 打开magisk，点击右上角的的三个点，点击设置
echo 往下翻，找到自动响应，设置为允许后把手表连接到电脑按任意键继续
pause > nul
echo.
echo 等待设备连接......
adb wait-for-device devices > nul
echo 将分辨率重置......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 将分辨率重置......
)
adb shell wm size reset
echo 修补并重启设备......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 复制magisk目录到/data/adb/......
)
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 移除原来的目录......
)
adb shell "su -c rm -R /data/adb/magisk/"
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 将目录传输到手表......
)
adb push magisk /sdcard/
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 复制目录至/data/adb/......
)
adb shell "su -c cp -R /sdcard/magisk /data/adb/"
if "%logging%"=="true" (
	call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 设置/data/adb/文件夹和文件权限为755......
)
adb shell "su -c chmod 755 -R /data/adb/magisk/"
adb shell "su -c chmod 755 -R /data/adb/magisk/*"
echo 重启设备......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 重启设备......
)
adb reboot
echo 完成！（6/7）
echo.
echo.
echo 等待设备启动（60秒,如完全启动完成按任意键继续）......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 等待设备启动（60秒）......
)
timeout 60
echo 等待设备连接......
adb wait-for-device devices >nul
echo 安装改版本号模块......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 安装改版本号模块......
)
echo --------------------------输出--------------------------
echo su -c magisk --install-module /sdcard/module.zip > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 删除设备中的module.zip......
)
echo 删除原来的module.zip......
adb shell "su -c rm -r /sdcard/module.zip"
echo 重启设备......
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 重启设备......
)
adb reboot
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 执行完成！
)
echo 完成！（7/7）
echo.
echo.
echo --------------------执行完成！--------------------
echo (按任意键返回菜单)
pause > nul
goto 选择器

:备份文件
cls
title 真的啥也不是啊的工具箱-备份文件
echo --------------------------------备份----------------------------------
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging%  进入了备份文件板块（5）。
)
echo 定期备份是个好习惯（别问我怎么知道的）
echo 想备份些什么？
echo 1.备份相册
echo 2.备份内部存储根目录（/sdcard）
echo 3.备份指定目录的文件
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 选择器)
if "%input%"=="1" (goto 备份相册)
if "%input%"=="2" (goto 备份内部存储根目录)
if "%input%"=="3" (goto 备份指定目录的文件)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 备份文件

:备份相册
echo 请输入你要保存备份的目录......（留空将备份到默认目录）
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 进入了备份文件板块（5）中的备份相册（1）。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 请求用户输入保存目录......
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 如果留空则会提取到backups\backup_!save_name!\。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
set input=backups\backup_%save_name%\
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=目录：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 备份文件)
echo 将会把相册备份到%input%，文件夹名为DCIM.
echo 开始备份......
echo 等待设备连接......
adb wait-for-device devices > nul
echo 已找到设备，开始备份......
echo 等待命令执行完成......
adb wait-for-device pull /sdcard/DCIM %input% >cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
goto 判断结果

:备份内部存储根目录
echo 请输入你要保存备份的目录......（留空将备份到默认目录）
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 进入了备份文件板块（5）中的备份根目录（2）。
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 请求用户输入保存目录......
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 如果留空则会提取到backups\backup_!save_name!\。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
set input=backups\backup_%save_name%\
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=目录：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 备份文件)
echo 将会把内部存储根目录备份到%input%，名为sdcard.
echo 开始备份......
echo 等待设备连接......
adb wait-for-device devices >nul
echo 已找到设备，开始备份......
echo 等待命令执行完成......
adb wait-for-device pull /sdcard %input% >cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
goto 判断结果

:备份指定目录的文件
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 进入了备份文件板块（5）中的备份自定义目录（3）。
)
echo 请输入你要备份的目录（设备中的目录，默认为/sdcard）......
set input1=/sdcard
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput1 设置为 [%%s] .\033[0m\n" "%input1%"
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 请求用户输入需要备份的目录......
)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 如果留空则会备份/sdcard。
)
set /p input1=目录：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput1 设置为 [%%s] .\033[0m\n" "%input1%"
)
if "%input%"=="0" (goto 备份文件)
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 请求用户输入保存目录......
)
echo 请输入你要保存备份的目录......（留空将备份到默认目录）
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 如果留空则会提取到backups\backup_!save_name!\。
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
set input=backups\backup_%save_name%\
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=目录：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 备份文件)
echo 将会把%input1%备份到%input% .
echo 开始备份......
echo 等待设备连接......
adb wait-for-device devices > nul
echo 已找到设备，开始备份......
echo 等待命令执行完成......
adb wait-for-device pull %input1% %input% >cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			set date_time_raw=!date:~0,10!_!time!&set date_time=!date_time_raw: =!
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
goto 判断结果


:判断结果
if "%logging%"=="true" (
	call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 分析结果......
)
set /p output= < cache\command_output.txt 
echo 输出:%output%
set output=%output:(=%
set output=%output:)=%
for /f "usebackq tokens=1-14 delims= "  %%i in (`echo %output%`) do set outputSpilt1=%%i & set outputSpilt2=%%j & set outputSpilt3=%%k & set outputSpilt4=%%l & set outputSpilt5=%%m & set outputSpilt6=%%n & set outputSpilt7=%%o & set outputSpilt8=%%p & set outputSpilt9=%%q & set outputSpilt10=%%r & set outputSpilt11=%%s & set outputSpilt12=%%t & set outputSpilt13=%%u & set outputSpilt14=%%v
findstr /C:"0 skipped" cache\command_output.txt | echo 命令成功执行完成！（按任意键返回菜单） & if "%logging%"=="true" & call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 命令成功执行完成，暂停。 & pause > nul & goto 备份文件
findstr /C:"couldn't read from device" cache\command_output.txt | echo 命令执行失败，请解开push锁！（按任意键返回菜单） & if "%logging%"=="true" & call log.bat 2 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo pull命令执行失败，用户没解开push锁，暂停。 &  pause > nul & goto 备份文件
if "%outputSpilt1%%outputSpilt2%%outputSpilt3%%outputSpilt4%"=="pull: building file list... " (
	echo 出错了！
	echo 貌似是系统还在创建文件目录的时候手表就断开连接了......
	if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：在建立目录时断开了连接
)
if "%outputspilt1%"=="[ " (
	echo 出错了！
	echo 错误原因：中途断开连接
	echo 已经完成的进度：%outputSpilt1%%outputSpilt2%
	echo 试着接稳数据线？
	if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：在传输时断开了连接
)
if "%outputSpilt2%"=="error: " (
	echo 出错了！
	if "%outputspilt3%%outputSpilt4%%outputSpilt5%%outputSpilt6%%outputSpilt7%"=="failed to get feature set: " (
		echo 错误原因：获取功能集失败
		if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的类别：获取功能集失败
		if "%outputSpilt8%%outputSpilt9%%outputSpilt10%"=="no devices/emulators found " (
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：无设备连接
			echo 具体错误原因：no devices/emulators found（无设备/虚拟机连接）
			echo 那个，这个怎么解决就不用说了吧
			echo 可能是正在传输的时候断开连接了，试着接稳数据线？
		)
		if "%outputSpilt8%%outputSpilt9%"=="device offline " (
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：设备离线了
			echo 具体错误原因：device offline（设备已经离线）
			echo 把手表拔掉重新插一遍？
		)
	)
	if "%outputspilt3%%outputSpilt4%%outputSpilt5%%outputSpilt6%"=="failed to create directory " (
		echo 错误原因：创建以下路径失败
		if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的类别：创建路径失败
		if "%outputSpilt8%%outputSpilt9%%outputSpilt10%"=="Illegal byte sequence " (
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：字符编码错误
			for /f "usebackq tokens=1-2 delims=."  %%i in (`echo %outputSpilt7%`) do echo %cd%%%j
			echo 具体错误原因：illegal byte sequence（非法字节序列）
			echo 文件中包含非正常的字符编码（大概率是中文）
			echo 解决方法：使用文件管理器把中文名字的文件夹命名为英文
		)
		if "%outputSpilt8%%outputSpilt9%"=="Permission denied " (
			echo %outputSpilt7%
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：拒绝访问
			echo 具体错误原因：Permission denied（进程拒绝访问）
			echo 试着把杀毒软件关掉？
			echo 还有，不要把文件备份在类似于C:\Windows\System32的这种存放系统文件的地方
		)
	if "%outputspilt3%%outputSpilt4%%outputSpilt5%%outputSpilt6%"=="cannot create file/directory " (
		if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的类别：无法创建路径
		echo 错误原因：无法创建路径
		echo 可能是因为路径输错或者中文出乱码了，试着把文件夹的路径改成英文的？
		)
		if "%outputSpilt8%%outputSpilt9%"=="Permission denied " (
			echo %outputSpilt7%
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：拒绝访问
			echo 具体错误原因：Permission denied（进程拒绝访问）
			echo 试着把杀毒软件关掉？
			echo 还有，不要把文件备份在C:\Windows\System32这种地方
		)
		if "%outputspilt3%%outputSpilt4%%outputSpilt5%"=="failed to copy " (
			if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的原因：复制失败
			echo 具体错误原因：拷贝%outputSpilt6%到%outputSpilt8%失败
			if "%outputSpilt9%%outputSpilt10%%outputSpilt11%%outputSpilt12%%outputSpilt13%"=="remote open failed: Permission denied " (
				if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 目前解析的根本原因：远程控制时被拒绝访问
				echo 根本错误原因：远程打开失败-拒绝访问
				echo 这我也不知道什么问题。。。
			)
		)
	)
)
echo （按任意键返回上级）
pause > nul
goto 备份文件

:优化系统
if "%logging%"=="true" call log.bat 1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% echo 进入了优化系统板块（6）。
cls
title 真的啥也不是啊的工具箱-优化系统
echo -------------------------------优化系统-------------------------------
echo 就小棺材这破手表......难评
echo 想干些什么？
echo 1.更改屏幕分辨率/DPI（屏幕密度）
echo 2.卸载系统更新
echo 3.管理软件包
echo 4.解开push锁
echo 5.使用Scrcpy投屏（要解开push锁）
echo 6.查看设备信息
echo 7.控制设备
echo 8.打开设备终端
echo 9.自定义命令
echo 10.打开小天才自检功能
echo 11.其他拓展功能
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 选择器)
if "%input%"=="1" (goto 更改分辨率)
if "%input%"=="2" (goto 卸载系统更新)
if "%input%"=="3" (goto 管理软件包)
if "%input%"=="4" (goto 解开push锁)
if "%input%"=="5" (goto Scrcpy投屏)
if "%input%"=="6" (goto 查看设备信息)
if "%input%"=="7" (goto 控制设备)
if "%input%"=="8" (goto 打开终端)
if "%input%"=="9" (goto 自定义命令)
if "%input%"=="10" (goto 打开自检功能)
if "%input%"=="11" (goto 其他拓展功能)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 优化系统

:更改分辨率
echo 想更改分辨率还是DPI？
echo 1.分辨率
echo 2.DPI
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 优化系统)
if "%input%"=="1" (goto 分辨率)
if "%input%"=="2" (goto DPI)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 优化系统

:分辨率
echo 以下是设备的分辨率（Physical size为默认，Override size为当前，数值为宽x高）
echo 等待设备连接......
adb wait-for-device shell wm size
echo 那么，你想要修改成什么呢？
echo 注:小天才屏幕的宽比高=8：9
echo （两项都留空将会恢复默认）
set width=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mwidth 设置为 [%%s] .\033[0m\n" "%width%"
)
set /p width=宽：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mwidth 设置为 [%%s] .\033[0m\n" "%width%"
)
if "%width%"=="0" (goto 优化系统)
set height=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mheight 设置为 [%%s] .\033[0m\n" "%height%"
)
set /p height=高：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mheight 设置为 [%%s] .\033[0m\n" "%height%"
)
if "%height%"=="0"  (goto 优化系统)
if "%width%"=="null" (
	if "%height%"=="null" (
		echo 将会把分辨率恢复默认......
		echo 等待设备连接......
		adb wait-for-device shell wm size reset
		goto 修改完成
	)
)
echo 将会把分辨率修改为%width% x %height% .
echo 等待设备连接......
adb wait-for-device shell wm size %width%x%height%
goto 修改完成


:修改完成
echo 完成！（按任意键继续）
pause > nul 
goto 优化系统

:DPI
echo 以下是设备的DPI（Physical density为默认，Override density为当前）
echo 注:数字越小手表上的界面越小，而且数字必须大于等于72
echo 如默认为320，设置为160会使界面缩小为原来的160/320=0.5倍
echo 这个和把分辨率修改为原来的2倍从大体上来说是一样的
echo 高版本桌面修改DPI会反复重启，建议修改分辨率
echo 等待设备连接......
adb wait-for-device shell wm density
echo 那么，你想要修改成什么呢？
echo （留空将会恢复默认）
set density=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdensity 设置为 [%%s] .\033[0m\n" "%density%"
)
set /p density=屏幕密度：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdensity 设置为 [%%s] .\033[0m\n" "%density%"
)
if "%density%"=="0" (goto 优化系统)
if "%density%"=="null" (
	echo 将会把DPI恢复为默认......
	adb shell wm density reset
	goto 修改完成
)
echo 将会把DPI修改为%density%.
echo 等待设备连接......
adb wait-for-device shell wm density %density%
goto 修改完成

:卸载系统更新
echo 这个功能将会卸载负责系统更新的软件。要继续吗?（输入yes继续，其他为取消）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="yes" (goto 卸载系统更新第二版)
echo 那么，按任意键返回上级......
pause >nul
goto 优化系统
:卸载系统更新第二版
echo 按任意键确认卸载......
pause > nul
echo 等待设备连接......
echo pm uninstall --user 0 com.xtc.systemupdate_i11 > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	echo %%i
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
goto 修改完成

:管理软件包
cls
echo --------------------------------管理软件包-----------------------------------
echo 在这里可以管理所有的软件（说实话看着会很头晕）
echo 要管理哪一类的应用？
echo 1.所有系统应用
echo 2.所有第三方应用
echo 3.按照应用包名搜索
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 优化系统)
if "%input%"=="1" (goto 管理系统应用)
if "%input%"=="2"  (goto 管理第三方应用)
if "%input%"=="3" (goto 管理自定义包名)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 管理软件包

:管理系统应用
cls
echo ------------------------------管理系统应用---------------------------------
echo 等待设备连接......
adb wait-for-device devices > nul
echo 获取软件包列表......
adb shell pm list packages -s > cache\command_output.txt
cls
echo ------------------------------管理系统应用---------------------------------
echo 当前检测到的系统应用：
set system_package_num=0
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set /a system_package_num+=1
	set system_package_!system_package_num!=%%i
	for /f "usebackq delims=" %%i in ('system_package_!system_package_num!') do set system_package_!system_package_num!=!%%i:~8,2147483647!
	for /f "usebackq delims=" %%i in ('system_package_!system_package_num!') do echo !system_package_num!.!%%i!
)
echo 注：输入0可以返回上一级
echo 要对哪一个进行操作？
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set selected_package_name=null
for /f "usebackq delims=" %%i in ('system_package_!input!') do set selected_package_name=!%%i!
if "%input%"=="0"  (goto 管理软件包)
if "%selected_package_name%"=="" (
	echo 没有检测到代号为!input!的软件包......（按任意键返回上一级）
	pause > nul
	goto 管理系统应用
) else (
	goto 管理已选择的应用
)

:管理第三方应用
cls
echo ------------------------------管理第三方应用---------------------------------
echo 等待设备连接......
adb wait-for-device devices > nul
echo 获取软件包列表......
adb shell pm list packages -3 > cache\command_output.txt
cls
echo ------------------------------管理第三方应用---------------------------------
echo 当前检测到的第三方应用：
set third_package_num=0
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set /a third_package_num+=1
	set third_package_!third_package_num!=%%i	
	for /f "usebackq delims=" %%i in ('third_package_!third_package_num!') do set third_package_!third_package_num!=!%%i:~8,2147483647!
	for /f "usebackq delims=" %%i in ('third_package_!third_package_num!') do set third_package_!third_package_num!=!%%i:~0,-1!
	for /f "usebackq delims=" %%i in ('third_package_!third_package_num!') do echo !third_package_num!.!%%i!
)
echo 注：输入0可以返回上一级
echo 要对哪一个进行操作？
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set selected_package_name=null
for /f "usebackq delims=" %%i in ('third_package_!input!') do set selected_package_name=!%%i!
if "%input%"=="0"  (goto 管理软件包)
if "%selected_package_name%"=="" (
	echo 没有检测到代号为!input!的软件包......（按任意键返回上一级）
	pause > nul
	goto 管理第三方应用
) else (
	goto 管理已选择的应用
)

:管理自定义包名
cls
echo ------------------------------搜索应用---------------------------------
echo 将会搜索所有包含输入字符的软件包名（包含的都算）
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
echo 等待设备连接......
adb wait-for-device devices > nul
echo 获取软件包列表......
adb shell pm list packages -s > cache\command_output.txt
adb shell pm list packages -3 >> cache\command_output.txt
if exist cache\command_output_reducted.txt del cache\command_output_reducted.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set output_package_name=%%i
	echo !output_package_name:~8,2147483647! >> cache\command_output_reducted.txt
)
del cache\command_output.txt
ren cache\command_output_reducted.txt command_output.txt
if not exist cache\command_output.txt (
	echo 没有找到包含字符串!input!的软件包......（按任意键返回菜单）
	pause > nul
	goto 管理自定义包名
) else (
	findstr "!input!" cache\command_output.txt >  cache\command_output_reducted.txt
	del cache\command_output.txt
	ren cache\command_output_reducted.txt command_output.txt
)

:自定义包名列表
cls
echo ------------------------------搜索应用---------------------------------
echo 当前搜索到包含字符串[!input!]的应用：
set search_package_num=0
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	set /a search_package_num+=1
	set search_package_!search_package_num!=%%i
	for /f "usebackq delims=" %%i in ('search_package_!search_package_num!') do set search_package_!search_package_num!=!%%i:~0,-1!
	for /f "usebackq delims=" %%i in ('search_package_!search_package_num!') do echo !search_package_num!.!%%i!
)
if "!search_package_num!"=="0" (
	echo.
	echo （暂无，按任意键返回上级）
	pause > nul
	goto 管理软件包
)
echo 注：输入0可以返回上一级
echo 要对哪一个进行操作？
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set selected_package_name=null
for /f "usebackq delims=" %%i in ('search_package_!input!') do set selected_package_name=!%%i!
if "%input%"=="0"  (goto 管理软件包)
if "%selected_package_name%"=="" (
	echo 没有检测到代号为!input!的软件包......（按任意键返回上一级）
	pause > nul
	goto 自定义包名列表
) else (
	goto 管理已选择的应用
)

:管理已选择的应用
cls
echo ------------------------------应用管理---------------------------------
echo 当前选中的软件包：[%selected_package_name%]
echo 要对它进行什么操作吗？
echo 1.获取关于它的信息
echo 2.将它的安装包提取出来
echo 3.将安装包提取出来并解析（不会保存安装包）
echo 4.启用这个应用
echo 5.禁用这个应用（藏起来但不卸载）
echo 6.清除这个软件的所有数据
echo 7.卸载它（不建议卸载系统应用）
echo 注：输入0可以返回上一级
echo 要对它进行什么操作？
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 管理软件包)
if "%input%"=="1" (goto 获取软件信息)
if "%input%"=="2"  (goto 提取软件安装包)
if "%input%"=="3"  (goto 提取软件安装包并解析)
if "%input%"=="4"  (goto 启用此应用)
if "%input%"=="5"  (goto 禁用此应用)
if "%input%"=="6"  (goto 清除应用数据)
if "%input%"=="7"  (goto 卸载此应用)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 管理已选择的应用

:获取软件信息
echo 等待设备连接......
adb wait-for-device devices > nul
echo 获取软件信息......
adb shell dumpsys package %selected_package_name% > cache\command_output.txt
if not exist aves\package_info\dumpsys md saves\package_info\dumpsys
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
adb shell dumpsys package %selected_package_name% > saves\package_info\dumpsys\package_info_%selected_package_name%_%save_name%.txt
adb shell dumpsys package %selected_package_name% 
echo.
echo （已保存到saves\package_info\dumpsys\package_info_%selected_package_name%_%save_name%.txt）
echo.
echo 以后会提供翻译的，因为我实在懒得写一大堆权限的中文说明（按任意键返回菜单）
pause > nul
goto 管理已选择的应用

:提取软件安装包
echo 请确定你已经解开了push锁！
echo 等待设备连接......
adb wait-for-device devices > nul
echo 读取软件包的路径.......
adb shell pm path %selected_package_name% > cache\command_output.txt
set /p selected_package_path= < cache\command_output.txt
set selected_package_path=!selected_package_path:~8,2147483647!
echo 软件包在设备中的路径：!selected_package_path!
echo 要把它提取到什么地方？
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
echo 如果留空则提取到默认目录[saves\extracted_packages\%selected_package_name%\%save_name%]内
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 管理已选择的应用)
if "%input%"=="null" (
	set save_path=saves\extracted_packages\%selected_package_name%\%save_name%
	echo 将会提取到默认路径[!save_path!]......
) else (
	set save_path=%input%
	echo 将会提取到路径[!save_path!]......
)
md saves\extracted_packages\%selected_package_name%\%save_name%
adb pull !selected_package_path! %save_path%
echo 完成！（按任意键返回菜单）
pause > nul
goto 管理已选择的应用

:提取软件安装包并解析
echo 读取软件包的路径.......
adb shell pm path %selected_package_name% > cache\command_output.txt
set /p selected_package_path= < cache\command_output.txt
set selected_package_path=!selected_package_path:~8,2147483647!
echo 软件包在设备中的路径：!selected_package_path!
echo 将其复制到缓存目录......
if exist cache\*.apk del cache\*.apk
adb pull !selected_package_path! cache\
ren cache\*.apk test.apk
echo 完成！
busybox sleep 0.5
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
set save_name=!save_name: =!
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
set save_path=saves\package_info\parsed_by_aapt\%selected_package_name%\%save_name%
md !save_path!
echo 软件的信息如下：
busybox sleep 0.5
echo -------------------------------------------------------
echo 基本信息：
echo.
aapt dump badging cache\test.apk >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
copy cache\command_output.txt !save_path!\badging.txt  >nul
type cache\command_output.txt
echo.
echo （按任意键继续）
pause > nul
echo -------------------------------------------------------
echo 所申请的权限：
echo.
aapt dump permissions cache\test.apk >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
copy cache\command_output.txt !save_path!\permissions.txt  >nul
type cache\command_output.txt
echo.
echo （按任意键继续）
pause > nul
echo -------------------------------------------------------
echo 文本配置信息：
echo.
aapt dump configurations cache\test.apk >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
copy cache\command_output.txt !save_path!\configurations.txt  >nul
type cache\command_output.txt
echo.
echo （按任意键继续）
pause > nul
echo -------------------------------------------------------
echo 资源信息（估计会有很多很多）：
echo.
aapt dump resources cache\test.apk >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
copy cache\command_output.txt !save_path!\resources.txt  >nul
type cache\command_output.txt
echo.
echo （按任意键继续）
pause > nul
echo -------------------------------------------------------
echo 字符常量池（可能会解析很久，别急）：
echo.
aapt dump strings cache\test.apk >cache\command_output.txt
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
copy cache\command_output.txt !save_path!\strings.txt  >nul
type cache\command_output.txt
echo.
echo -------------------------------------------------------
echo 所有的信息都已保存到!save_path!中。
echo （按任意键继续）
pause > nul
goto 管理已选择的应用
:启用此应用
echo 等待设备连接......
adb wait-for-device devices > nul
echo 执行命令......
adb shell pm enable %selected_package_name%
echo 完成！（按任意键返回菜单）
pause > nul
goto 管理已选择的应用

:禁用此应用
echo 等待设备连接......
adb wait-for-device devices > nul
echo 执行命令......
adb shell pm disable-user --user 0 %selected_package_name%
echo 完成！（按任意键返回菜单）
pause > nul
goto 管理已选择的应用

:清除应用数据
echo ----------------------------警告------------------------------
echo 接下来的操作将会清除该应用的所有数据。
echo 要继续吗？
echo （输入yes直接继续，其他取消）
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 管理已选择的应用)
if "%input%"=="yes"  (
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo 执行命令......
	adb shell pm clear %selected_package_name%
	echo 完成！（按任意键返回菜单）
	pause > nul
	goto 管理已选择的应用
)
echo 已取消......（按任意键返回菜单）
pause > nul
goto 管理已选择的应用
	
:卸载此应用
echo ----------------------------警告------------------------------
echo 接下来的操作将会卸载该应用。
echo 要继续或者备份一下安装包吗？
echo 注：如果卸载的是系统应用就算备份了安装包也不一定装的回去
echo （输入yes直接继续，backup备份后继续，其他取消）
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 管理已选择的应用)
if "%input%"=="yes"  (
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo 执行命令......
	adb shell pm uninstall %selected_package_name%
	echo 完成！（按任意键返回菜单）
	pause > nul
	goto 管理软件包
)
if "%input%"=="backup" (
	echo 等待设备连接......
	adb wait-for-device devices > nul
	adb shell pm path %selected_package_name% > cache\command_output.txt
	set /p selected_package_path= < cache\command_output.txt
	set selected_package_path=!selected_package_path:~8,2147483647!
	echo 软件包在设备中的路径：!selected_package_path!
	echo 提取中......
	set save_date=%date:~0,10%
	set save_date_year=%date:~0,4%
	set save_date_month=%date:~5,2%
	set save_date_day=%date:~8,2%
	set save_time_hour=%time:~0,2%
	set save_time_min=%time:~3,2%
	set save_time_sec=%time:~6,2%
	set save_name=!save_date_year!_!save_date_month!_!save_date_day!_!save_time_hour!_!save_time_min!_!save_time_sec!
	set save_name=!save_name: =!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
	)
	set save_path=backups\backup_package_%selected_package_name%\%save_name%
	md !save_path!
	adb pull !selected_package_path! !save_path!
	echo 已经将安装包备份到!save_path!。
	echo 备份命令执行完成，请检查备份是否成功后再继续执行！！（按任意键继续卸载）
	pause > nul
	echo 卸载中......
	echo pm uninstall %selected_package_name% > cache\running_shell_command.txt
	adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
	for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
		echo %%i
		if "%logging%"=="true" (
			if %log_level% GEQ 1 (
				
				echo [!date_time!]  adb.exe[%adb_server_PID%] ADB输出：%%i  >>data\log\log_%log_number%.log
			)
		)
	)
	echo 完成！（按任意键返回菜单）
	pause > nul
	goto 管理软件包
	
)
echo 已取消......（按任意键返回菜单）
pause > nul
goto 管理已选择的应用

:解开push锁
echo 等待设备连接......
adb wait-for-device shell am start com.qualcomm.qti.qmmi/.framework.MainActivity
echo 接下来将会有用手操作手表的要求
echo 已经打开了一个界面，请检查手表上有没有出现一个灰色的界面
echo 如果有，按任意键继续，并按接下来的步骤操作
pause >nul
echo 按下右下角的重启按钮，往下划屏幕找到重启到QMMI （不要点别的，别问我怎么知道的）
echo 勾选后再往下翻，按确定；手表会重启一次回到这个页面；
echo 同样按右下角的重启按钮，往下划屏幕找到重启至正常模式，勾选后再往下翻，按确定；
echo (按任意键继续)
pause > nul
goto 修改完成

:Scrcpy投屏
title 真的啥也不是啊的工具箱-Scrcpy投屏
echo 请确定已经解开了push锁！
echo 等待设备连接......
adb wait-for-device devices >nul
echo 注：如果出现Press any key to continue...的提示，按回车键继续就行
echo -------------------------输出---------------------------- 
scrcpy
echo --------------------------------------------------------- 
if "%errorlevel%"=="1" (
echo 返回值为1，可能出现了一些小问题（比如手表没连上或者断连了）
)
echo 执行完成！
pause > nul
goto 优化系统

:查看设备信息
echo 等待设备连接......
for /f "usebackq delims=" %%i in (`adb wait-for-device shell getprop ro.product.model`) do set modelName=%%i
for /f "usebackq delims=" %%i in (`adb wait-for-device shell getprop ro.product.current.softversion`) do set softwareVersion=%%i
echo 完成！
echo 当前连接的设备为：%modelName%-%softwareVersion%
echo 这个输出会有点长，建议慢慢看
echo (按任意键继续)
pause >nul
echo ---------------------------------------------------
echo build.prop 信息：
busybox sleep 1
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
adb wait-for-device shell getprop 
if not exist saves\prop_config md saves\prop_config
adb wait-for-device shell getprop  >> saves\prop_config\config_%modelname%-%softwareversion%_%save_name%.txt
echo 考虑到win7有输出上限，已经把输出保存到了saves\prop_config\config_%modelname%-%softwareversion%_%save_name%.txt里面
echo (按任意键继续)
echo ---------------------------------------------------
pause > nul
echo 网络信息：
busybox sleep 1
adb wait-for-device shell ifconfig
echo (按任意键继续)
echo ---------------------------------------------------
pause > nul
goto 修改完成

:控制设备
echo 想干些什么？
echo 1.重启至其他模式
echo 2.对设备进行操作
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 优化系统)
if "%input%"=="1"  (goto 重启至其他模式)
if "%input%"=="2" (goto 对设备进行操作)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 优化系统

:重启至其他模式
echo ------------------------------------
echo 想重启到什么模式？
echo 1.正常模式
echo 2.Fastboot模式（bootloader）
echo 3.Recovery模式（没什么用）
echo 4.edl模式（9008）
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 控制设备)
if "%input%"=="1" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 下达重启指令中...... & adb wait-for-device reboot & goto 修改完成)
if "%input%"=="2" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 下达重启指令中...... & adb wait-for-device reboot bootloader & goto 修改完成)
if "%input%"=="3" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 下达重启指令中...... & adb wait-for-device reboot recovery & goto 修改完成)
if "%input%"=="4" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 下达重启指令中...... & adb wait-for-device reboot edl & goto 修改完成)
echo 你貌似输错了......按任意键返回菜单
pause > nul 
goto 优化系统

:对设备进行操作
echo ------------------------------------
echo 想进行什么操作？
echo 1.按下电源键
echo 2.按下返回键
echo 3.按下回车键
echo 4.按下删除键
echo 5.按下音量加键
echo 6.按下音量减键
echo 7.输入自定义文本
echo 8.点击指定坐标
echo 9.自定义划动屏幕
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 优化系统)
if "%input%"=="1" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：26 & adb shell input keyevent 26 & goto 修改完成)
if "%input%"=="2" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：4 & adb shell input keyevent 4 & goto 修改完成)
if "%input%"=="3" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：66 & adb shell input keyevent 66 & goto 修改完成)
if "%input%"=="4" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：67 & adb shell input keyevent 67 & goto 修改完成)
if "%input%"=="5" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：24 & adb shell input keyevent 24 & goto 修改完成)
if "%input%"=="6" (echo 等待设备连接...... & adb wait-for-device devices > nul & echo 对设备发送按键：25 & adb shell input keyevent 25 & goto 修改完成)
if "%input%"=="7" (echo 等待设备连接...... & adb wait-for-device devices > nul & goto 自定义输入)
if "%input%"=="8" (echo 等待设备连接...... & adb wait-for-device devices > nul & goto 自定义点击)
if "%input%"=="9" (echo 等待设备连接...... & adb wait-for-device devices > nul & goto 自定义划动)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 优化系统

:自定义输入
cls
echo -------------------------------自定义输入-------------------------------
title 真的啥也不是啊的工具箱-自定义输入
echo 这个脚本将会反复执行，无法退出，除非关闭这个窗口
set input=default_text
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=需要代替输入的文本：
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
echo 等待设备连接......
echo 输入 "%input%" ......
adb wait-for-device shell input text %input%
echo 完成！（按任意键继续）
pause > nul
goto 自定义输入

:自定义点击
echo 接下来请输入点击点的坐标（左上角为原点）
set input-x=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x 设置为 [%%s] .\033[0m\n" "%input-x%"
)
set /p input-x=x轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x 设置为 [%%s] .\033[0m\n" "%input-x%"
)
set input-y=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y 设置为 [%%s] .\033[0m\n" "%input-y%"
)
set /p input-y=y轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y 设置为 [%%s] .\033[0m\n" "%input-y%"
)
echo 等待设备连接......
adb wait-for-device shell input tap %input-x% %input-y%
goto 修改完成

:自定义划动
echo 滑动需要输入起始点和终点，长度选填（可以留空）
echo 起始点：
set input-x1=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x1 设置为 [%%s] .\033[0m\n" "%input-x1%"
)
set /p input-x1=	x轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x1 设置为 [%%s] .\033[0m\n" "%input-x1%"
)
set input-y1=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y1 设置为 [%%s] .\033[0m\n" "%input-y1%"
)
set /p input-y1=	y轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y1 设置为 [%%s] .\033[0m\n" "%input-y1%"
)
echo.
echo 终点：
set input-x2=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x2 设置为 [%%s] .\033[0m\n" "%input-x2%"
)
set /p input-x2=	x轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-x2 设置为 [%%s] .\033[0m\n" "%input-x2%"
)
set input-y2=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y2 设置为 [%%s] .\033[0m\n" "%input-y2%"
)
set /p input-y2=	y轴：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-y2 设置为 [%%s] .\033[0m\n" "%input-y2%"
)
set duration=0
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mduration 设置为 [%%s] .\033[0m\n" "%duration%"
)
echo.
set /p duration=持续时间（毫秒）：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mduration 设置为 [%%s] .\033[0m\n" "%duration%"
)
echo 设置完成，将会在%duration%ms内从x:%input-x1% y:%input-y1%滑动到x:%input-x2% y:%input-y2%。
echo 等待设备连接......
adb wait-for-device shell input swipe %input-x1% %input-y1% %input-x2% %input-y2%
goto 修改完成

:打开终端
cls
echo --------------------------设备终端-----------------------------
title 真的啥也不是啊的工具箱-设备终端
echo 将会打开设备的终端，输入exit可以退出
echo 等待设备连接......
adb wait-for-device shell
echo.
echo --------------------------------------------------------------
echo 终端已退出（按任意键返回菜单）
pause > nul
goto 优化系统
:自定义命令
cls
echo --------------------------自定义命令-----------------------------
title 真的啥也不是啊的工具箱-自定义命令
echo 这里可以随意地使用任何指令
echo 接下来就是你自己的天地了！（将打开cmd）
echo 输入exit就可以返回工具箱了
busybox sleep 3
cmd
echo 完成！（按任意键返回菜单）
goto 优化系统
:打开自检功能
cls
echo ------------------------------打开自检---------------------------------
echo 这里可以打开小天才的自检页面，相信你会需要的，可以调很多实用的设置
echo 需要干些啥？
echo 1.打开自检主程序
echo 2.打开adb界面（但是没打开adb就不能用这个，有啥用啊）
echo 3.打开调试设置界面
echo 4.打开网络设置界面
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 优化系统)
if "%input%"=="1" (echo 等待设备连接......& adb wait-for-device shell am start com.xtc.selftest/.MainActivity & echo 完成！（按任意键返回菜单）& pause > nul & goto 打开自检功能)
if "%input%"=="2" (echo 等待设备连接......& adb wait-for-device shell am start com.xtc.selftest/.ui.DebugActivity & echo 完成！（按任意键返回菜单）& pause > nul & goto 打开自检功能)
if "%input%"=="3" (echo 等待设备连接......& adb wait-for-device shell am start com.xtc.selftest/.ui.ControllerActivity & echo 完成！（按任意键返回菜单）& pause > nul & goto 打开自检功能)
if "%input%"=="4" (echo 等待设备连接......& adb wait-for-device shell am start com.xtc.selftest/.ui.NetworkSettingsActivity & echo 完成！（按任意键返回菜单）& pause > nul & goto 打开自检功能)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 打开自检功能

:其他拓展功能
cls
echo -----------------------------其他拓展功能-----------------------------
echo 给进阶的玩家们用的，萌新不建议使用
title 真的啥也不是啊的工具箱-拓展功能
echo 需要干些啥？
echo 1.安装Magisk模块
echo 2.安装Edxposed
echo 3.记录和查看安卓日志
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 优化系统)
if "%input%"=="1"  (goto 安装模块)
if "%input%"=="2" (goto 安装Edxposed)
if "%input%"=="3"  (goto 记录和查看安卓日志)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 其他拓展功能

:安装模块
title 真的啥也不是啊的工具箱-安装模块
cls
echo -----------------------------安装模块---------------------------------
title 真的啥也不是啊的工具箱-安装模块
echo 提示：没有用magisk管理root是不能装模块的
echo 请输入模块所在的路径或者把它拖进这个窗口
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=路径:
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input: =%"=="0" (
	goto 其他拓展功能
)
echo 将文件复制到此文件夹......
copy %input% cache\module.zip > nul
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m完成，返回值: %%s\033[0m\n" "%errorlevel%"
)
if errorlevel 4 (echo 写文件时出现了错误......盘满了？ & pause >nul & goto 安装模块)
if errorlevel 3 (echo 预置的错误终止了操作...... & pause >nul & goto 安装模块)
if errorlevel 2 (echo 你通过ctrl+c终止了操作...... & pause >nul & goto 安装模块)
if errorlevel 1 (echo 未找到此文件...... & pause >nul & goto 安装模块)
if errorlevel 0 (echo 完成！& echo 将文件传输进手表......)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m将文件module.zip传输进入手表......\033[0m\n"
)
echo 等待设备连接......
adb wait-for-device devices >nul
for /f "usebackq delims== " %%i in (`adb push cache\module.zip /sdcard`) do set output1=%%i
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m传输完成，输出储存在变量 output1 .\033[0m\n"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m正在删除原module.zip......\033[0m\n"
)
del cache\module.zip >nul
echo 完成！（1/2）
echo 开始安装模块......
echo 等待设备连接......
adb wait-for-device devices >nul
echo 安装模块......
echo --------------------------输出--------------------------
echo su -c magisk --install-module /sdcard/module.zip > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo 指令已执行，最后一行出现Done就是成功了
busybox sleep 2
echo 删除设备中原来的module.zip......
adb shell "su -c rm -r /sdcard/module.zip"
echo 完成！（2/2）
echo 安装完成了，要重启吗？（输入yes继续，其他为取消）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == yes (goto 重启设备)
echo 那么设备将不会重启
:模块安装完成
echo 安装完成！
echo （按任意键返回菜单）
pause > nul
goto 其他拓展功能
:重启设备
echo 下达重启指令中......
adb reboot
goto 模块安装完成

:安装Edxposed
echo -----------------安装Edxposed（转载自热铁）---------------------
title 真的啥也不是啊的工具箱-安装Edxposed
echo 请确认你安装了Magisk，没有安装别的Edxposed并且解开了push锁！
echo 要继续吗？（输入yes继续，其他为取消）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == yes (goto 安装Edxposed第二版)
echo 那么，按任意键返回菜单......
pause > nul
goto 优化系统
:安装Edxposed第二版
echo 把文件夹传输进手表......
echo 等待设备连接......
adb wait-for-device push edxposed\ /sdcard
echo 完成！（1/5）
echo 等待两秒喘口气......
echo.
busybox sleep 2
echo 安装模块：riru-core......
echo --------------------------输出--------------------------
echo su -c magisk --install-module /sdcard/edxposed/riru-core.zip > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo 完成！（2/5）
echo 等待两秒喘口气......
echo.
busybox sleep 2
echo 安装模块：Edxposed.....
echo --------------------------输出--------------------------
echo su -c magisk --install-module /sdcard/edxposed/Edxposed.zip > cache\running_shell_command.txt
adb wait-for-device shell  < cache\running_shell_command.txt > cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo 完成！（3/5）
echo 等待两秒喘口气......
echo.
busybox sleep 2
echo 开始安装应用：Edxposed Manager.....
echo --------------------------输出--------------------------
adb wait-for-device install -r Edxposed_manager.apk > cache\command_output.txt 2>&1
PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
type cache\command_output.txt
for /f "usebackq delims=" %%i in (cache\command_output.txt) do (
	if "%logging%"=="true" (
		if %log_level% GEQ 1 (
			
			echo [!date_time!] adb.exe[%adb_server_PID%]ADB输出：%%i  >>data\log\log_%log_number%.log
		)
	)
)
echo --------------------------------------------------------
echo 完成！（4/5）
busybox sleep 2
echo 删除原来的目录......
adb shell "su -c rm -r /sdcard/edxposed"
echo 完成！（5/5）
echo.
echo 安装完成了，要重启吗？（输入yes为是，其他为否）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == yes (goto 重启设备)
echo 那么设备将不会重启
echo.
echo 安装完成！
echo （按任意键返回菜单）
pause > nul
goto 其他拓展功能

:记录和查看安卓日志
cls
echo -------------------------------记录日志-----------------------------
title 真的啥也不是啊的工具箱-记录日志
echo 将会把安卓日志显示到屏幕上并保存
echo 请输入要记录的行数，若无限制则留空
title 真的啥也不是啊的工具箱-记录日志
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=记录行数：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="null" (
	echo 等待设备连接......
	adb wait-for-device devices > nul
	echo 将在3秒后输出从本次开机到现在的日志并持续输出，直到拔出数据线......
	busybox sleep 3
	echo 以最小化窗口启动辅助工具作为日志收集器......
	set save_date=%date:~0,10%
	set save_date_year=%date:~0,4%
	set save_date_month=%date:~5,2%
	set save_date_day=%date:~8,2%
	set save_time_hour=%time:~0,2%
	set save_time_min=%time:~3,2%
	set save_time_sec=%time:~6,2%
	set save_name=!save_date_year!_!save_date_month!_!save_date_day!_!save_time_hour!_!save_time_min!_!save_time_sec!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "!save_name!"
	)
	if not exist saves\log md saves\log
	start /MIN helper log_collector saves\log\log_!save_name!.txt
	echo 启动完成，日志将会保存到 %cd%\saves\log\log_!save_name!.txt
	busybox sleep 1
	echo -------------------------------日志-----------------------------
	adb logcat
	goto 安卓日志收集完成
)
echo 等待设备连接......
adb wait-for-device devices > nul
echo 将在3秒后输出从本次开机开始记录的日志，将会输出%input%行......
busybox sleep 3
echo 以最小化窗口启动日志收集器......
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
if not exist saves\log md saves\log
start /MIN helper log_collector saves\log\log_%save_name%.txt -t %input%
echo 启动完成，日志将会保存到 %cd%\saves\log\log_%save_name%.txt
busybox sleep 1
echo -------------------------------日志-----------------------------
adb logcat -t %input%
:安卓日志收集完成
echo ----------------------------------------------------------------
echo 完成！（日志保存到 %cd%\saves\log\log_%save_name%.txt，按任意键返回菜单）
pause > nul
goto 其他拓展功能




:设置与其他
cls
echo -------------------------------设置与其他-----------------------------
echo 这里原来的功能就是标题上的东西，但现在可能不仅仅是这个了（是啥我不说）
title 真的啥也不是啊的工具箱-设置与其他
echo 需要干些啥？
echo 1.一般设置
echo 2.检测问题和校验文件
echo 3.恢复为初始状态
echo 4.关于这个脚本
echo 5.更新日志
echo 6.查看“你知道吗”？
echo 7.给其他人定制的功能
echo 8.精神状态炸裂
echo 9.去你（make过去式）msgbox
echo 10.原地蓝屏
echo 11.开发者选项
echo 12.拓展包
echo 13.其他Windows命令
cecho {%defaultcolor:~0,1%C}14.千万别点{\n}{%defaultcolor%}
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 选择器)
if "%input%"=="1" (goto 设置)
if "%input%"=="2" (goto 检测问题)
if "%input%"=="3" (goto 恢复设置)
if "%input%"=="4" (goto 关于)
if "%input%"=="5" (goto 更新日志)
if "%input%"=="6" (goto 你知道吗？)
if "%input%"=="7" (goto 定制功能)
if "%input%"=="8" (goto 精神状态炸裂)
if "%input%"=="9" (goto 关闭msgbox)
if "%input%"=="10" (goto 一键蓝屏)
if "%input%"=="11" (goto 开发者选项)
if "%input%"=="12" (goto 读取拓展包列表) 
if "%input%"=="13" (goto 其他功能) 
if "%input%"=="14" (goto 千万别点) 
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 设置与其他
:设置
cls
echo --------------------------------一般设置------------------------------
title 真的啥也不是啊的工具箱-设置与其他
echo 当前设置状态（输入数字进行更改）:
if "%showstartcompletedpercent%"=="true" (
	busybox printf "1.启动时显示加载进度：    "
	busybox printf "\033[1;42;37m开启\033[0m\n"
) else (
	busybox printf "1.启动时显示加载进度：    "
	busybox printf "\033[1;41;37m关闭\033[0m\n"
)
if "%showeditor%"=="true" (
	busybox printf 2.在"你知道吗？"中显示作者：
	busybox printf "\033[1;42;37m开启\033[0m\n"
) else (
	busybox printf 2.在"你知道吗？"中显示作者：
	busybox printf "\033[1;41;37m关闭\033[0m\n"
)
if "%preloadtips%"=="true" (
	busybox printf "3.预加载提示文本配置：    "
	busybox printf "\033[1;42;37m开启\033[0m\n"
) else (
	busybox printf "3.预加载提示文本配置：    "
	busybox printf "\033[1;41;37m关闭\033[0m\n"
)
if "%furtherstartinformation%"=="true" (
	busybox printf "4.显示更详细的启动信息：  "
	busybox printf "\033[1;42;37m开启\033[0m\n"
) else (
	busybox printf "4.显示更详细的启动信息：  "
	busybox printf "\033[1;41;37m关闭\033[0m\n"
)
if "%startwithadmin%"=="true" (
	busybox printf "5.在启动时获取管理员：    "
	busybox printf "\033[1;42;37m开启\033[0m\n"
) else (
	busybox printf "5.在启动时获取管理员：    "
	busybox printf "\033[1;41;37m关闭\033[0m\n"
)
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if %input% == 0  (goto 设置与其他)
if "%input%"=="1"  (
	echo.
	echo 描述：
	echo.
	echo 在启动时显示/隐藏启动进度。
	echo 打开可以使你对启动的进度有一个了解，关闭可以加快启动速度。
	echo.
	echo （按任意键更改）
	echo.
	pause > nul
	if "%showstartcompletedpercent%"=="false" (
		goto 显示进度
	) else (
		goto 关闭进度
	)
)
if "%input%"=="2"  (
	echo.
	echo 描述：
	echo.
	echo 在功能"你知道吗？"（7-5）中打开/关闭作者显示。
	echo 关闭它将会在自定义"你知道吗？"内容时起到帮助。
	echo.
	echo （按任意键更改）
	echo.
	pause > nul
	if "%showeditor%"=="false" (
		goto 显示作者
	) else (
		goto 关闭作者
	)
)
if "%input%"=="3"  (
	echo.
	echo 描述：
	echo.
	echo 在启动时加载提示文字（比如小提示和"你知道吗？"中的文本）。
	echo 开启将会在启动时加载所有文本，关闭则不会加载，大幅提升启动速度。
	echo.
	echo （按任意键更改）
	echo.
	pause > nul
	if "%preloadtips%"=="false" (
		goto 预加载提示
	) else (
		goto 不预加载提示
	)
)
if "%input%"=="4"  (
	echo.
	echo 描述：
	echo.
	echo 在启动时显示更加详细的启动信息。
	echo 开启将会在启动时显示详细信息，关闭则不会显示，会很小幅度地提升启动速度。
	echo.
	echo （按任意键更改）
	echo.
	pause > nul
	if "%furtherstartinformation%"=="false" (
		goto 显示详细信息
	) else (
		goto 不显示详细信息
	)
)
if "%input%"=="5"  (
	echo.
	echo 描述：
	echo.
	echo 在启动时会尝试获取管理员权限。
	echo 如果手动开启管理员权限，可能会解决某些未知问题，但拖载将不可用。
	echo.
	echo （按任意键更改）
	echo.
	pause > nul
	if "%startwithadmin%"=="false" (
		goto 以管理员启动
	) else (
		goto 不以管理员启动
	)
)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 设置
:显示进度
echo 设置变量......
set showstartcompletedpercent=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mshowstartcompletedpercent 设置为 [%%s] .\033[0m\n" "%showstartcompletedpercent%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.showstartcompletedpercent=false >> setting.showstartcompletedpercent=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.showstartcompletedpercent=false" (
		echo setting.showstartcompletedpercent=true  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
echo 修改预读取文件......
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m添加show_loaded_percent_sign......\033[0m\n"
)
echo true > data\defaultsettings_batversion\show_loaded_percent_sign
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:关闭进度
echo 设置变量......
set showstartcompletedpercent=false
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.showstartcompletedpercent=true >> setting.showstartcompletedpercent=false\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.showstartcompletedpercent=true" (
		echo setting.showstartcompletedpercent=false  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
echo 修改预读取文件......
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m移除show_loaded_percent_sign......\033[0m\n"
)
if exist data\defaultsettings_batversion\show_loaded_percent_sign del data\defaultsettings_batversion\show_loaded_percent_sign
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:显示作者
echo 设置变量......
set showeditor=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mshoweditor 设置为 [%%s] .\033[0m\n" "%showeditor%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.showeditor=false >> setting.showeditor=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.showeditor=false" (
		echo setting.showeditor=true  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:关闭作者
echo 设置变量......
set showeditor=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mshoweditor 设置为 [%%s] .\033[0m\n" "%showeditor%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.showeditor=true >> setting.showeditor=false\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.showeditor=true" (
		echo setting.showeditor=false  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:预加载提示
echo 设置变量......
set preloadtips=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mpreloadtips 设置为 [%%s] .\033[0m\n" "%preloadtips%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.preloadtips=false >> setting.preloadtips=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.preloadtips=false" (
		echo setting.preloadtips=true >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
echo 修改预读取文件......
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m添加pre-load_tip_text_sign......\033[0m\n"
)
echo true > data\defaultsettings_batversion\pre-load_tip_text_sign 
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:不预加载提示
echo 设置变量......
set preloadtips=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mpreloadtips 设置为 [%%s] .\033[0m\n" "%preloadtips%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.preloadtips=true >> setting.preloadtips=false \033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.preloadtips=true" (
		echo setting.preloadtips=false   >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
echo 修改预读取文件......
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m移除pre-load_tip_text_sign......\033[0m\n"
)
if exist data\defaultsettings_batversion\pre-load_tip_text_sign del data\defaultsettings_batversion\pre-load_tip_text_sign 
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:显示详细信息
echo 设置变量......
set furtherstartinformation=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mpreloadtips 设置为 [%%s] .\033[0m\n" "%preloadtips%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.furtherstartinformation=false >> setting.furtherstartinformation=true \033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.furtherstartinformation=false" (
		echo setting.furtherstartinformation=true   >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:不显示详细信息
set furtherstartinformation=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mfurtherstartinformation 设置为 [%%s] .\033[0m\n" "%furtherstartinformation%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.furtherstartinformation=true >> setting.furtherstartinformation=false \033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.furtherstartinformation=true" (
		echo setting.furtherstartinformation=false   >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:以管理员启动
set startwithadmin=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstartwithadmin 设置为 [%%s] .\033[0m\n" "%startwithadmin%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.startwithadmin=false >> setting.startwithadmin=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.startwithadmin=false" (
		echo setting.startwithadmin=true   >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:不以管理员启动
set startwithadmin=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mstartwithadmin 设置为 [%%s] .\033[0m\n" "%startwithadmin%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：setting.startwithadmin=true >> setting.furtherstartinformation=false\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="setting.startwithadmin=true" (
		echo setting.startwithadmin=false   >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 设置
:检测问题
cls
echo ----------------------------检测问题----------------------------
echo 你有遇到什么问题吗？
echo 请输入你遇到的问题的代号：
echo 1.突然报某文件不是可执行程序的错误
echo 2.突然报找不到dll无法继续运行的错误
echo 3.在一键root的时候安装模块失败导致无法绑定的错误
echo 4.脚本突然莫名其妙闪退的错误
echo 5.脚本中文本提示不正确的错误
echo 6.运行一次ADB命令都会卡很久的问题
echo 7.其他错误（可以反馈一下）
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 设置与其他)
if "%input%"=="1" (goto 深度检查文件)
if "%input%"=="2" (goto 深度检查文件)
if "%input%"=="3" (goto 使用模块备份文件)
if "%input%"=="4" (goto 调查日志)
if "%input%"=="5" (goto 反馈与建议)
if "%input%"=="6" (goto 修复adb疑似无法启动)
if "%input%"=="7" (goto 反馈与建议)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 检测问题
:深度检查文件
set missing_file=0
echo 遇到了这种问题，很可能是缺失了文件，将会检查文件夹中的所有文件......
busybox sleep 1
echo 开始检查......
echo -----------------------------------------------
echo 缺失文件：
for /f "usebackq delims=" %%i in (data\file_list_full.txt) do (	
	set checking_file=%%i
	if not exist !checking_file! echo !checking_file! & set /a missing_file+=1
)
if not exist data\file_list_full.txt echo. &echo 好好好，文件列表文件都没了，肯定是文件缺失了 & echo 试着把丢失的文件下载回来，问题或许会得到解决（标准结局）。& echo （按任意键返回菜单）& pause > nul & goto 检测问题
if !missing_file! == 0 echo 		（无）
echo -----------------------------------------------
echo 已丢失的文件：!missing_file!个
echo -----------------------------------------------
echo.
if !missing_file! == 0 echo 暂未发现问题......试着把报错的截图发给开发者看看？
if !missing_file! GEQ 1 echo 试着把丢失的文件下载回来，问题或许会得到解决。
echo （按任意键返回菜单）
pause > nul
goto 检测问题
:调查日志
echo 脚本莫名其妙闪退，很可能是因为脚本出问题了
echo 查看日志终止的地方，可能会找到问题所在。
set log_lastest_1=null
set log_lastest_2=null
set log_lastest_3=null
set log_lastest_4=null
set log_lastest_5=null
for %%i in (data\log\log_*.log) do (
	set log_lastest_5=!log_lastest_4!
	set log_lastest_4=!log_lastest_3!
	set log_lastest_3=!log_lastest_2!
	set log_lastest_2=!log_lastest_1!
	set log_lastest_1=%%i 
)
if not "!log_lastest_1!"=="null" (
	echo 检测到最近5次记录的日志（按时间排序）：
	if not "!log_lastest_5!"=="null" echo 1.!log_lastest_5:~9,2147483647!
	if not "!log_lastest_4!"=="null" echo 2.!log_lastest_4:~9,2147483647!
	if not "!log_lastest_3!"=="null" echo 3.!log_lastest_3:~9,2147483647!
	if not "!log_lastest_2!"=="null" echo 4.!log_lastest_2:~9,2147483647!
	if not "!log_lastest_1!"=="null" echo 5.!log_lastest_1:~9,2147483647!
	echo 要查看哪一个日志？
	set input=null
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)	
	set /p input=你的选项：
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
	)
	if "%input%"=="0" (goto 检测问题)
	if "%input%"=="5" (explorer !log_lastest_1! & echo. & echo. & echo 看一下可能是在哪里里发生了错误，发给开发者吧（按任意键返回菜单） & pause > nul & goto 检测问题)
	if "%input%"=="4" (explorer !log_lastest_2! & echo. & echo. & echo 看一下可能是在哪里里发生了错误，发给开发者吧（按任意键返回菜单） & pause > nul & goto 检测问题)
	if "%input%"=="3" (explorer !log_lastest_3! & echo. & echo. & echo 看一下可能是在哪里里发生了错误，发给开发者吧（按任意键返回菜单） & pause > nul & goto 检测问题)
	if "%input%"=="2" (explorer !log_lastest_4! & echo. & echo. & echo 看一下可能是在哪里里发生了错误，发给开发者吧（按任意键返回菜单） & pause > nul & goto 检测问题)
	if "%input%"=="1" (explorer !log_lastest_5! & echo. & echo. & echo 看一下可能是在哪里里发生了错误，发给开发者吧（按任意键返回菜单） & pause > nul & goto 检测问题)
	echo 你貌似输错了......按任意键返回菜单
	pause > nul
	goto 调查日志
) else (
	echo 没有检测到日志文件......试着把日志记录打开，出问题后再来这看看吧
	echo （按任意键返回菜单）
	pause > nul
	goto 检测问题
)

:使用模块备份文件
echo 出现这种问题可能是版本号模块出问题了，将会使用备份文件......
copy data\others\module.backup module.zip
echo 执行完成！（按任意键返回上级）
pause > nul
goto 检测问题

:修复adb疑似无法启动
echo 出现这种问题可能是adb服务卡住了
echo 请关闭所有的杀毒软件，按任意键之后将会尝试恢复......
pause > nul
adb kill-server
taskkill /IM adb.exe -f
taskkill /PID %adb_server_PID% -f
adb start-server
echo 完成！（按任意键返回菜单）
pause > nul
goto 检测问题

:反馈与建议
echo 有什么问题的话，都可以找真的啥也不是啊
echo 只要不是太离谱的要求我都可以的
echo 联系方式：QQ（3106974502）
echo.
echo （按任意键返回菜单）
pause > nul
goto 检测问题

:修复options.ini
cls
echo ----------------------------出错了！----------------------------
echo 你的文件夹中的options.ini不见了......
echo 需要修复以继续启动，但这将会重置所有设置。
echo 要继续吗？（输入yes继续，其他取消）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="yes" (goto 修复options.ini第二版)
echo 那么，按任意键退出......
pause > nul
exit
:修复options.ini第二版
echo 正在恢复......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m删除options.ini......\033[0m\n"
)
if exist options.ini del options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m创建options.ini......\033[0m\n"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入一行注释\033[0m\n"
)
echo //最好不要动这里面的东西，不然可能会炸 >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：debugging.debugmode=false\033[0m\n"
)
echo debugging.debugmode=false   >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入： debugging.showskillcontent=false\033[0m\n"
)
echo debugging.showskillcontent=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：debugging.logging=true\033[0m\n"
)
echo debugging.logging=true >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.firststart=true\033[0m\n"
)
echo general.firststart=true >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.lastupdate=2024/02/19_13:41:34\033[0m\n"
)
echo general.lastupdate=2024/02/19_13:41:34  >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.versionname=1.1.4\033[0m\n"
)
echo general.versionname=1.1.4 >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.showeditor=true\033[0m\n"
)
echo setting.showeditor=true >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.showstartcompletedpercent=true\033[0m\n" "%showstartcompletedpercent%"
)
echo setting.showstartcompletedpercent=true >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.preloadtips=false\033[0m\n"
)
echo setting.preloadtips=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.furtherstartinformation=false\033[0m\n"
)
echo setting.furtherstartinformation=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.startwithadmin=false\033[0m\n"
)
echo setting.startwithadmin=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m添加first_start_sign\033[0m\n"
)
echo true > data\defaultsettings_batversion\first_start_sign
echo 完成！（按任意键将会重启脚本）
pause > nul
cls
goto 读取options.ini

:恢复设置
echo 将会重置工具箱的设置。确定吗？（yes为是，其他为否）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="yes" (goto 重置)
echo 那么，按任意键返回主菜单......
pause > nul
goto 设置与其他
:重置
echo 正在恢复......
echo 64 > data\defaultsettings_batversion\number_of_skills.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在number_of_skills.txt中写入：64\033[0m\n"
)
echo 11 > data\defaultsettings_batversion\number_of_props.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在number_of_props.txt中写入：11\033[0m\n"
)
echo %numberofprop% > data\defaultsettings_batversion\number_of_props.txt
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m删除options.ini......\033[0m\n"
)
del options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m创建options.ini......\033[0m\n"
)
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入一行注释\033[0m\n"
)
echo //最好不要动这里面的东西，不然可能会炸 >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：debugging.debugmode=%%s\033[0m\n" "%debugmode%"
)
echo debugging.debugmode=%debugmode%   >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入： debugging.showskillcontent=false\033[0m\n"
)
echo debugging.showskillcontent=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：debugging.logging=%%s\033[0m\n" "%logging%"
)
echo debugging.logging=%logging% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.firststart=true\033[0m\n"
)
echo general.firststart=true >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.lastupdate=%%s\033[0m\n" "%lastupdate%"
)
echo general.lastupdate=%lastupdate% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.versionname=%%s\033[0m\n" "%versionname%"
)
echo general.versionname=%versionname% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：general.filesinfile=%%s\033[0m\n" "%filesinfile%"
)
echo general.filesinfile=%filesinfile% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.showeditor=%%s\033[0m\n" "%showeditor%"
)
echo setting.showstartcompletedpercent=%showstartcompletedpercent% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.showstartcompletedpercent=%%s\033[0m\n" "%showstartcompletedpercent%"
)
echo setting.showeditor=%showeditor% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.preloadtips=%%s\033[0m\n" "%preloadtips%"
)
echo setting.preloadtips=%preloadtips% >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.furtherstartinformation=false\033[0m\n"
)
echo setting.furtherstartinformation=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中插入：setting.startwithadmin=false\033[0m\n"
)
echo setting.startwithadmin=false >> options.ini
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m添加first_start_sign\033[0m\n"
)
echo true > data\defaultsettings_batversion\first_start_sign
echo 完成！（按任意键将会重启脚本）
pause > nul
cls
goto 读取options.ini
:关于
echo ---------------------关于脚本----------------------
echo 这个脚本啥也不是，就是借鉴（？）了一些别人的然后整合一下
echo 其实也有我自己的东西，比如整个功能2，功能3，功能5，功能6和功能7
echo 但是我为了编这个真的尽力了（炸裂）
echo 我第一次有这个想法的时候是在11月1日的时候
echo 当时是为了帮助一些萌新（我太懒了，虽然现在也是）
echo 不管怎么样，有什么事好好说，反正这个只是做着玩玩的，不要较真
echo （按任意键继续）

pause > nul
echo ---------------------关于开发者--------------------
echo 主编者：
echo 真的啥也不是啊
echo 是的，如同他的名字，真的啥也不是
echo 是一个初中牲，没什么实力
echo 我甚至不知道该写什么所以就只好只写这些了
echo （按任意键继续）
echo --------------------------------------------------
pause > nul
echo 特别鸣谢：
echo 十三怀旧（帮助提供思路和“你知道吗？”的内容，制作拓展包）
echo SB1.0（提供“你知道吗？”的内容）
echo 你哪个省的（提供“你知道吗？”的内容）
echo 总之，谢谢你们愿意支持我
echo （按任意键返回菜单）
echo --------------------------------------------------
pause > nul
goto 设置与其他

:更新日志
if "%debugmode%"=="true" (
	busybox printf "\033[1;42;37m读取update_log.txt......\033[0m\n"
)
type data\update_log.txt
echo.
echo （按任意键返回菜单）
pause > nul
goto 设置与其他

:你知道吗？
if "!loadedtips!"=="false" (
	echo 正在加载资源包，请稍后......
	set numberofcontent=0
	for /f "usebackq delims=" %%i in (data\tips_in_script.txt) do (
		set /a numberofcontent+=1
		if "%logging%"=="true" (
			
			call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将变量numberofcontent（读取到的内容数量）自加1（当前为!numberofcontent!）。   
		)
		set option=%%i 
		for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set prop=%%i 
		for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set value=%%j
		for /f "usebackq tokens=1-2 delims= " %%i in (`echo !prop!`) do set prop=%%i
		if not "!prop:~0,2!"=="//" set !prop!=!value!
		if "%logging%"=="true" (
			
			call log.bat 0 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 将提示[!prop!]设置以下内容：!value!
		)
		if "!debugmode!"=="true" (
			if "!showskillcontent!"=="true" (
				busybox printf "\033[1;43;37m读取到 提示名：%%s，内容：%%s\033[0m\n" "!prop!" "!value!"
				busybox printf "\033[1;46;37m%%s 设置为 [%%s] .\033[0m\n" "!prop!" "!value!"
			)
		)
		for /f "usebackq tokens=1-3 delims=_" %%i in (`echo !prop!`) do (
			set type=%%k
			if "!type!"=="skill" (
				set /a numberofskills+=1
				if "%logging%"=="true" (
					
				call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 这是一个在"你知道吗？"里的内容，让这玩意的变量自加1（numberofskills，当前为!numberofskills!）
				)
				if "%debugmode%"=="true" (
					if "!showskillcontent!"=="true" (
						busybox printf "\033[1;46;37mnumberofskills 设置为 [%%s] .\033[0m\n" "!numberofskills!" 
					)
				)
				if "!debugmode!"=="true" (
					busybox printf "\033[1;43;37m读取到的是一个你知道吗中的内容（当前%%s个）\033[0m\n" "!numberofskills!"
				)
		) else (	
			if "!type!"=="tipmain" (	
				set /a numberoftips+=1	
				if "%logging%"=="true" (
						
						call log.bat -1 log_%log_number%.log %log_level% script_batversion.bat %main_script_PID% %logging% 这是一个在小提示里的内容，让这玩意的变量自加1（numberoftips，当前为!numberoftips!）
					)
					if "%debugmode%"=="true" (
						if "!showskillcontent!"=="true" (
							busybox printf "\033[1;46;37mnumberoftips 设置为 [%%s] .\033[0m\n" "!numberoftips!" 
						)
					)
					if "!debugmode!"=="true" (
						busybox printf "\033[1;43;37m读取到的是一个在主页的小提示里中的内容（当前%%s个）\033[0m\n" "!numberoftips!"
					)
				) else ( 
					if "!debugmode!"=="true" (
						busybox printf "\033[1;43;37m这只是一个普通的提示\033[0m\n"
					)
				)
			)
		)
	)
	echo 完成！
	set loadedtips=true
)
echo -------------------------------------------
echo 你知道吗？
set /a skillnum=%random%%%%numberofskills%+1
::%random%是1-65536的随机数（鬼晓得是不是伪随机数），%%就是求余数，+1是为了防止出现0这个东西
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mskillnum 设置为 [%%s] .\033[0m\n" "%skillnum%"
)
set skillname=a_little_skill_!skillnum!
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mskillname 设置为 [%%s] .\033[0m\n" "%skillname%"
)
for /f "usebackq delims=" %%i in ('%skillname%') do cecho !%%i!{\n}{%defaultcolor%}
echo.
::特殊的需要输出的都放这里就行

if "!skillnum!"=="8" (
	if "!debugmode!"=="true" (
		busybox printf "\033[1;46;37mnumberofskills 当前为 [%%s] .\033[0m\n" "!numberofskills!"
	)
	set /a chance_3=100000000/!numberofskills!/!numberofskills!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mchance_3 设置为 [%%s] .\033[0m\n" "!chance_3!"
	)
	set /a chance_4=100000000/!numberofskills!/!numberofskills!/!numberofskills!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mchance_4 设置为 [%%s] .\033[0m\n" "!chance_4!"
	)
	set /a chance_5=100000000/!numberofskills!/!numberofskills!/!numberofskills!/!numberofskills!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mchance_5 设置为 [%%s] .\033[0m\n" "!chance_5!"
	)
	set /a chance_6=100000000/!numberofskills!/!numberofskills!/!numberofskills!/!numberofskills!/!numberofskills!
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mchance_6 设置为 [%%s] .\033[0m\n" "!chance_6!"
	)
	echo 注:
	echo 连续3次的几率：!chance_3!/100000000
	echo 连续4次的几率：!chance_4!/100000000
	if "!chance_5!"=="0" (
		echo 连续5次的几率：不足一亿分之一
		echo 你这是写了多少啊
	) else (
		echo 连续5次的几率：!chance_5!/100000000
		if "!chance_6!"=="0" (
			echo 连续6次的几率：不足一亿分之一
			echo 甜腻腻的这玩意只给我用2147483648以下的计算
			echo 算了吧就不用十亿计算了
		) else (
			echo 连续6次的几率：!chance_6!/100000000
		)
	)
	echo （取整数）
)

::分割线（下面是输出作者）
if "%showeditor%"=="true" (
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mshoweditor 为 [%%s] ,将会展示作者\033[0m\n" "%showeditor%"
	)
	if %skillnum% LEQ 31 if %skillnum% GEQ 19  (
		if "%debugmode%"=="true" (
			busybox printf "\033[1;46;37mskillnum 为 [%%s] ,>=19且<=31，判定作者：十三怀旧\033[0m\n" "%skillnum%"
		)
			echo 					--十三怀旧
			goto 作者输出完成
	)
	if %skillnum% LEQ 48 if %skillnum% GEQ 40  (
		if "%debugmode%"=="true" (
			busybox printf "\033[1;46;37mskillnum 为 [%%s] ,>=40且<=48，判定作者：SB1.0\033[0m\n" "%skillnum%"
		)
				echo 					--SB1.0
				goto 作者输出完成
	)
	if %skillnum% LEQ 57 if %skillnum% GEQ 53  (
		if "%debugmode%"=="true" (
			busybox printf "\033[1;46;37mskillnum 为 [%%s] ,>=53且<=57，判定作者：你哪个省的\033[0m\n" "%skillnum%"
		)
			echo 					--你哪个省的
			goto 作者输出完成
	)

)
if "%showeditor%"=="true" (
	if "%debugmode%"=="true" (
		busybox printf "\033[1;46;37mskillnum 为 [%%s] ,不处于特殊范围，判定作者：真的啥也不是啊\033[0m\n" "%skillnum%"
	)
	echo 					--真的啥也不是啊
)
:作者输出完成
echo 第%skillnum%条/共计%numberofskills%条
echo -------------------------------------------
echo （按任意键返回菜单）
pause > nul
goto 设置与其他

:定制功能
cls
echo -------------------------------定制功能-----------------------------
echo 别看了，这里没啥东西
echo 1.把图片/视频导入相册（要解开push锁）
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 设置与其他)
if "%input%"=="1" (goto 导入相册)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 定制功能

:导入相册
echo 请输入要传输进手表的文件的路径或者拖进来
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=路径：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 导入相册)
echo 请输入文件的类型
echo 1.图片
echo 2.视频
set input-type=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-type 设置为 [%%s] .\033[0m\n" "%input-type%"
)
set /p input-type=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-type 设置为 [%%s] .\033[0m\n" "%input-type%"
)
if "%input-type%"=="0" (goto 导入相册)
if "%input-type%"=="1" (goto 导入图片)
if "%input-type%"=="2"  (goto 导入视频)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 定制功能

:导入图片
echo 等待设备连接......
adb wait-for-device devices > nul
echo 开始导入......
adb push %input% /sdcard/DCIM/Camera
echo 完成！（按任意键继续）
pause > nul 
goto 定制功能

:导入视频
echo 等待设备连接......
adb wait-for-device devices > nul
echo 开始导入......
adb push %input% /sdcard/DCIM/Video
echo 完成！（按任意键继续）
pause > nul 
goto 定制功能

:精神状态炸裂
echo.
echo.
echo 哇哇哇哇哇哇
busybox sleep 1
echo.
echo 真有人点进这里了
busybox sleep 1
echo.
echo 你好啊
busybox sleep 1
echo.
busybox printf 我觉得我这个脚本大概要
busybox sleep 0.5
set repeatnum=0
busybox printf 114514
busybox sleep 0.02
:别停啊
if "%repeatnum%"=="60" (
goto 继续啊
)
busybox printf "\033[1;40;37m%%s\033[0m" "%random%"
busybox sleep 0.02
set /a repeatnum+=1
goto 别停啊
:继续啊
busybox printf 年就能编完了\n
busybox sleep 0.5
echo.
echo 发完疯了
busybox sleep 0.5
echo.
echo 编的时候有一点很烦
busybox sleep 0.5
echo.
busybox printf "\033[1;40;37m那个\033[0m"
busybox sleep 0.2
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;40;37mbat脚本的编译器\033[0m"
busybox sleep 0.4
busybox printf "\033[1;40;37m只有脚本有一点点问题\033[0m"
busybox sleep 0.6
busybox printf "\033[1;40;37m他就\033[0m"
busybox sleep 0.4
busybox printf "\033[1;40;37m直\033[0m"
busybox sleep 0.1
busybox printf "\033[1;40;37m接\033[0m"
busybox sleep 0.1
busybox printf "\033[1;40;37m闪\033[0m"
busybox sleep 0.1
busybox printf "\033[1;40;37m退\033[0m"
busybox sleep 0.1
busybox printf "\033[1;40;37m真的是\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m服了\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m啊\033[0m\n"
echo.
busybox sleep 0.2
busybox printf "\033[1;40;37m我也\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m真\033[0m"
busybox sleep 0.1
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;40;37m服了\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m我那手表\033[0m"
busybox sleep 0.4
busybox printf "\033[1;40;37m又\033[0m"
busybox sleep 0.1
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;40;37m砖了\033[0m\n"
echo.
busybox sleep 0.2
busybox printf "\033[1;40;37m而且\033[0m"
busybox sleep 0.2
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;40;37mDe-buff\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m还拉满了\033[0m\n"
echo.
busybox sleep 0.4
busybox printf "\033[1;40;37m好像没电了\033[0m"
busybox sleep 0.4
busybox printf "\033[1;40;37m而且电流\033[0m"
busybox sleep 0.2
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;43;37m0.021A\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m玩你\033[0m"
busybox sleep 0.2
busybox printf "\033[1;41;37m（屏蔽词）\033[0m\n" & cecho {\u0007}
echo.
busybox sleep 0.2
busybox printf "\033[1;40;37m短接了\033[0m"
busybox sleep 0.2
busybox printf "\033[1;45;37m114514\033[0m"
busybox sleep 0.2
busybox printf "\033[1;40;37m天\033[0m"
busybox sleep 0.1
busybox printf "\033[1;40;37m终于连上了\033[0m\n"
echo.
busybox sleep 0.5
busybox printf "\033[1;40;37m然后超级恢复连不上\033[0m\n"
echo.
busybox sleep 0.9
busybox printf "\033[1;40;37m用fh_loader就是\033[0m\n"
echo.
busybox printf "	  _____                           \n"
busybox printf "        |  ___|                        \n"
busybox printf "        | |__ _ __ ___  _ __       \n"
busybox printf "        |  __| '__| '__/ _ \| '__|   \n"
busybox printf "        | |__| |  | | | (_) | |         \n"
busybox printf "        \____/_|  |_|  \___/|_|    \n"
echo.
busybox sleep 0.5
busybox printf "\033[1;40;37m我\033[0m"
busybox sleep 0.1
busybox printf "\033[1;41;37m（屏蔽词）\033[0m" & cecho {\u0007}
busybox sleep 0.2
busybox printf "\033[1;40;37m炸了\033[0m"
busybox sleep 0.2
busybox printf "\033[1;44;37m啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊\033[0m\n"
echo.
busybox sleep 0.1
echo 算了
busybox sleep 0.5
echo.
echo 就到这里吧
busybox sleep 0.5
echo.
echo 这里已经是我脚本的1505行了
busybox sleep 0.5
echo.
echo 这个板块以后再更新
busybox sleep 0.5
echo.
echo （按任意键返回菜单）
pause > nul
echo.
echo 你被骗了
busybox sleep 1
echo.
echo 好了不开玩笑了，这次是真的了
echo.
echo （按任意键返回菜单）
pause > nul
goto  设置与其他
:关闭msgbox
echo 正在强制终止进程wscript.exe......
taskkill /im wscript.exe -f
echo 完成！（按任意键继续）
pause > nul
goto 设置与其他

:一键蓝屏
echo 如果你的电脑是WIN7，那么大概率会蓝屏
echo 但WIN10和WIN11对不会
echo 原理就是在powershell里面输入wininit
echo 所以，要继续吗？（yes为是，其他为否）
set input=no
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="yes" (
	goto 蓝屏
)
echo 那么，按任意键返回上级......
pause > nul
goto 设置与其他
:蓝屏
echo 按任意键蓝屏......
pause > nul
start powershell wininit
busybox sleep 1
echo 你电脑还活着？那如果你没开杀毒软件的话绝对不是WIN7
echo （按任意键继续）
pause > nul
echo.
echo 接下来是方案二，原理是杀死进程svchost.exe
echo 这个在WIN7行不通，但在WIN10如果你是以管理员直接运行了main-script.bat打开这个脚本的话应该可以，WIN11就不知道了
echo 还要继续的话，按任意键继续
pause > nul
taskkill /im svchost.exe -f
echo 你电脑还活着？那如果你是WIN10的话应该开了杀毒软件
echo 如果没有而且电脑还没蓝的话应该电脑也是半死半活的状态了
echo （按任意键继续）
pause > nul
echo.
echo 接下来是方案三，这个很智障，就是疯狂打开cmd（会打开1000个）
echo 把电脑内存吃满直到爆炸
echo 这个在基本在每个版本都行
echo 如果你现在还要继续的话，按任意键继续
pause > nul
echo 如果现在还想反悔的话可以给10秒，想清楚了按任意键继续
timeout 10
set open=0
:疯狂打开cmd
if not "%open%"=="1000" (
start cmd
set /a open+=1
echo 打开了%open%/1000个
goto 疯狂打开cmd
)
taskkill /im cmd.exe -f
echo 你电脑还活着？那就是真的厉害了
echo 我也拿你电脑没办法了
echo 但是为什么这个脚本还活着？？？
echo （按任意键返回菜单）
pause > nul
goto 设置与其他
:开发者选项
cls
echo -------------------------------开发者选项-----------------------------
echo 是的，这就是开发者选项
title 真的啥也不是啊的工具箱-设置与其他
echo 需要干些啥？
if "%debugmode%"=="true" (
	echo 1.关闭开发者
) else (
	echo 1.打开开发者
)
if "%logging%"=="false" (
	echo 2.开启记录日志
) else (
	echo 2.关闭记录日志
)
echo 3.显示当前环境的所有变量
echo 4.删除save文件夹所有的文件
echo 5.删除所有备份文件
echo 6.更新长文件列表
echo 7.更改日志记录等级
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0"  (goto 设置与其他)
if "%input%"=="1"  (
	if "%debugmode%"=="true" (
		goto 关闭开发者
	) else (
		goto 打开开发者
	)
)
if "%input%"=="2"  (
	if "%logging%"=="false" (
		goto 打开记录日志
	) else (
		goto 关闭记录日志
	)
)
if "%input%"=="3"  (goto 列举变量)
if "%input%"=="4" (goto 删除save)
if "%input%"=="5" (goto 删除backup)
if "%input%"=="6" (goto 更新长文件列表)
if "%input%"=="7" (goto 更改日志记录等级)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 开发者选项

:打开开发者
echo 打开开发者中......
echo 设置变量......
set debugmode=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mdebugmode 设置为 [%%s] .\033[0m\n" "%debugmode%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：debugging.debugmode=false >> debugging.debugmode=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="debugging.debugmode=false" (
		echo debugging.debugmode=true  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:关闭开发者
echo 关闭开发者中......
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：debugging.debugmode=true >> debugging.debugmode=false\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="debugging.debugmode=true" (
		echo debugging.debugmode=false  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
echo 设置变量......
set debugmode=false
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:打开记录日志
echo 打开记录日志中......
set logging=true
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mlogging 设置为 [%%s] .\033[0m\n" "%showeditor%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：debugging.logging=false >> debugging.logging=true\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="debugging.logging=false" (
		echo debugging.logging=true  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 开发者选项

:关闭记录日志
echo 关闭记录日志中......
set logging=false
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37mlogging 设置为 [%%s] .\033[0m\n" "%showeditor%"
)
echo 设置options.ini......
if "%debugmode%"=="true" (
	busybox printf "\033[1;43;37m在options.ini中修改：debugging.logging=true >> debugging.logging=false\033[0m\n"
)
for /f "usebackq delims=" %%i in (options.ini) do (
	set option=%%i
	for /f "usebackq tokens=1-2 delims= " %%i in (`echo !option!`) do set option=%%i
	if "!option!"=="debugging.logging=true" (
		echo debugging.logging=false  >> options_reducted.ini
	) else (
		echo !option! >> options_reducted.ini
	)
)
rename options.ini options_last.ini
rename options_reducted.ini options.ini
del options_last.ini
goto 开发者选项

:列举变量
set save_date=%date:~0,10%
set save_date_year=%date:~0,4%
set save_date_month=%date:~5,2%
set save_date_day=%date:~8,2%
set save_time_hour=%time:~0,2%
set save_time_min=%time:~3,2%
set save_time_sec=%time:~6,2%
set save_name=%save_date_year%_%save_date_month%_%save_date_day%_%save_time_hour%_%save_time_min%_%save_time_sec%
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37msave_name 设置为 [%%s] .\033[0m\n" "%save_name%"
)
echo 以下是当前环境中的变量
echo 导出中......
if not exist saves\variables md saves\variables
for /f "usebackq" %%i in (`set`) do echo [%%i] >> saves\variables\variables_%save_name%.txt
echo.
for /f "usebackq" %%i in (`set`) do echo [%%i]
echo （保存到saves\variables\variables_%save_name%.txt）
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:删除save
echo ------------------------------------警告----------------------------
echo 此功能将会清除所有备份文件。
echo 要继续吗？（输入yes继续，其他返回上级）
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if not "%input%"=="yes" (goto 开发者选项)
echo 删除saves文件夹中所有文件......
rd saves /S /Q
echo 重建目录......
md saves\extracted_packages
md saves\file_informations
md saves\log
md saves\package_info
md saves\prop_config
md saves\variables
echo true > saves\removed
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项
:删除backup
echo 删除backups文件夹中所有文件......
rd backups /S /Q
echo true > backups\removed
echo 重建目录......
md backups
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:更新长文件列表
echo ------------------------------------警告----------------------------
echo 此功能比较危险，如果在不能确定文件齐全的情况下更新文件列表会导致无法校验文件。
echo 要继续吗？（输入yes继续，其他返回上级）
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if not "%input%"=="yes" (goto 开发者选项)
echo 更新中......
echo 更新列表：data\*.txt
dir data\*.txt /s /b >data\file_list_full.txt
echo 更新列表：data\defaultsettings_batversion\*
dir data\defaultsettings_batversion\* /s /b >>data\file_list_full.txt
echo 更新列表：data\others\*
dir data\others\* /s /b >>data\file_list_full.txt
echo 更新列表：systrace\*
dir systrace\* /s /b >>data\file_list_full.txt
echo 更新列表：magisk\*
dir magisk\* /s /b >>data\file_list_full.txt
echo 更新列表：firmware\*
dir firmware\* /s /b >>data\file_list_full.txt
echo 更新列表：edxposed\*
dir edxposed\* /s /b >>data\file_list_full.txt
::不错的参数名，我喜欢（bushi）
echo 更新列表：*
for %%i in (*) do echo %%i >>data\file_list_full.txt
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:更改日志记录等级
echo 此功能将会更改日志记录的详细程度。
echo 当前的日志记录等级：[!log_level!]
echo 具体如下：
echo -----------------------------------
echo 更低-不记录日志（还不如直接关掉）
echo -3 - 只记录致命错误（基本不记录）
echo -2 - 记录到错误信息（记录的较少）
echo -1 - 记录到警告信息（只记录问题）
echo 0  - 记录到普通信息（比较正常）
echo 1  - 记录到普通调试（比较详细，默认）
echo 2  - 记录到详细调试（非常详细）
echo 更高/输入不正常的值-记录到详细调试（没什么用，直接改2）
echo -----------------------------------
echo 但是，日志记录得越详细，运行速度相应会变慢。
echo 要将这个值更改为什么？
set input=1
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set log_level=%input%
echo %input% > data\defaultsettings_batversion\logging\logging_level.txt 
echo 完成！（按任意键返回菜单）
pause > nul 
goto 开发者选项

:读取拓展包列表
cls
echo ---------------------------------拓展包------------------------------
echo 读取拓展包列表......
echo [Extension_List] > cache\extension_read_name.txt
set /a read_extensions=0
for %%i in (extensions\*) do (
	set extension_rawname=%%i
	for /f "usebackq delims='.'" %%a in ('!extension_rawname!') do set extension_name=%%a
	set extension_name=!extension_name:~11,2147483647!
	set extension.!extension_name!.rawname=!extension_rawname:~11,2147483647!
	set extension_data_path=extensions\data\!extension_name!.txt
	set extension.!extension_name!.name=未知
	set extension.!extension_name!.force_start_mode=0
	for /f "usebackq delims=" %%i in (!extension_data_path!) do (
		set option=%%i 
		for /f "usebackq tokens=1-2 delims='='" %%i in (`echo !option!`) do set prop=%%i & set value=%%j
		set extension.!extension_name!.!prop:~0,-1!=!value:~0,-1!
	)
	set /a read_extensions+=1
	set extension_set_name_var=extension.!extension_name!.name
	echo !extension_set_name_var!  >> cache\extension_read_name.txt
	set extension_function_num_!read_extensions!=!extension_name!

)
for /f "usebackq delims=" %%i in (cache\extension_read_name.txt) do set /a extension_num+=1
set line=0
cls
echo ---------------------------------拓展包------------------------------
echo 检测到已正确安装的拓展包：
echo 想要对哪一个进行操作？
:读取拓展
if not %line% == 0 (
	set readline=0
	for /f "usebackq delims=" %%i in (cache\extension_read_name.txt) do (
		if "!readline!"=="%line%" (
			set output_name=%%i
		)
		set /a readline+=1
	)
)
if not %line% == 0 (
	for %%i in (!output_name!) do echo !line!.!%%i!
)
::这真的是经优化过的最好的能输出有变量名的变量的方法了
if %line% GEQ %read_extensions% ( 
	goto 读取拓展完成
) else (
	set /a line+=1
	goto 读取拓展
)
:读取拓展完成
echo 注：输入0可以返回上一级
set input=空
set /p input=你的选项:
if !input! == 0 (goto 设置与其他)
for %%i in (extension_function_num_%input%) do (
	if not "!%%i!"=="" (
		echo ---------------------------------
		set executing_extension_name_id=!%%i!
		for %%i in (extension.!executing_extension_name_id!.force_start_mode) do set executing_extension_force_start_mode=!%%i!
		for %%i in (extension.!executing_extension_name_id!.name) do set executing_extension_name_text=!%%i! 
		for %%i in (extension.!executing_extension_name_id!.rawname) do set executing_extension_name_raw=!%%i!
		echo 已选择的拓展包:!executing_extension_name_text!（ID：!executing_extension_name_id!）
		echo 要对它做什么吗？
		if not "!executing_extension_force_start_mode!"=="3" (
			if not "!executing_extension_force_start_mode!"=="1" (echo 1.在当前窗口中执行 （执行完了会自动退出）) else (echo （本拓展包禁止在窗口内启动）)
			if not "!executing_extension_force_start_mode!"=="2" (echo 2.在新窗口中执行) else (echo （本拓展包禁止在窗口外启动）)
		) else (
			echo （本拓展包禁止被启动）
		)
		echo 3.查看该拓展包的信息
		echo 注：输入0可以返回上一级
		set input=null
		set /p input=你的选项:
		if !input! == 0 (goto 设置与其他)
		if not !executing_extension_force_start_mode! == 1 if not !executing_extension_force_start_mode! == 3 if !input! == 1  (goto 执行拓展包-当前窗口)
		if not !executing_extension_force_start_mode! == 2 if not !executing_extension_force_start_mode! == 3 if !input! == 2 (goto 执行拓展包-新窗口)
		if !input! == 3 (goto 执行拓展包-查看信息)
		echo 你貌似输错了......（按任意键返回菜单）
		pause > nul
		cls
		goto 读取拓展包列表
	)
	echo 未找到代码为!input!的拓展包......（按任意键返回菜单）
	pause > nul
	cls
)
goto 读取拓展包列表

:执行拓展包-当前窗口
cls
extensions\%executing_extension_name_id%
echo 执行完成！（按任意键返回上级）
pause > nul
goto 读取拓展包列表
:执行拓展包-新窗口
set current_directory=%cd%
if "%executing_extension_name_raw:~-3,3%"=="bat" (start extensions\%executing_extension_name_raw% & goto 拓展包启动完成)
if "%executing_extension_name_raw:~-3,3%"=="cmd" (start extensions\%executing_extension_name_raw% & goto 拓展包启动完成)
explorer %cd%\extensions\%executing_extension_name_raw%
:拓展包启动完成
echo 执行完成！（按任意键返回上级）
pause > nul
goto 读取拓展包列表

:执行拓展包-查看信息
echo ---------------------------------
if not "%executing_extension_name_text%"==" " (echo 拓展包名称：%executing_extension_name_text%) else (echo 拓展包名称：未知)
if not "%executing_extension_name_raw%"=="" (echo 对应文件名：%executing_extension_name_raw%) else (echo 对应文件名：错误)
for %%i in (extension.%executing_extension_name_id%.author) do if not "!%%i!"=="" (echo 拓展包作者：!%%i!) else (echo 拓展包作者：未知)
for %%i in (extension.%executing_extension_name_id%.version) do if not "!%%i!"=="" (echo 拓展包版本：!%%i!) else (echo 拓展包版本：未知)
if  "!executing_extension_force_start_mode!"=="1" (echo 此拓展包禁止在窗口内启动)
if  "!executing_extension_force_start_mode!"=="2" (echo 此拓展包禁止在窗口外启动)
if  "!executing_extension_force_start_mode!"=="3" (echo 此拓展包禁止在脚本内被启动（装饰品？？）)
for %%i in (extension.%executing_extension_name_id%.description) do echo 描述：& if not "!%%i!"=="" (echo 	!%%i!) else (echo 	（空）)
echo.
echo ---------------------------------
echo （按任意键返回菜单）
pause > nul
goto 读取拓展包列表


:其他功能
cls
echo -------------------------------其他命令-----------------------------
echo 别看了，这里也没啥东西
echo 1.把ip解析为地址（或相反）
echo 2.运行powershell命令
echo 3.查看某个文件/文件夹的详细信息
echo 4.随机生成一串字符（不是中文）
echo 注：输入0可以返回上一级
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
if "%input%"=="0" (goto 设置与其他)
if "%input%"=="1" (goto 解析ip)
if "%input%"=="2" (goto 运行powershell命令)
if "%input%"=="3"  (goto 查看文件详细信息)
if "%input%"=="4" (goto 随机生成字符)
echo 你貌似输错了......按任意键返回菜单
pause > nul
goto 其他功能

:解析ip
echo 请输入要解析的ip/地址名......
set input=null
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
set /p input=你的选项：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput 设置为 [%%s] .\033[0m\n" "%input%"
)
echo 使用ping指令解析中......
set lines=0
set info=无
for /f "usebackq tokens=1-12 delims= " %%i in (`ping  -a %input% -n 1`) do (
	if "!lines!"=="0" (
		if "%%i"=="正在" (
			set location= [%%k]
			set location2=%%l
		) else (
			set info=错误：%%i %%j %%k %%l %%m %%n %%o %%p %%q %%r %%s %%t 
			goto ip/地址输出完成
		)
	)
	if "!location2!"=="具有" (
		set location2=[无法解析]
	)	
	if "!lines!"=="1" (
		if "%%i"=="来自" (
			set info=信息：   [%%m %%n]
		) else (
			set info=错误：%%i %%j %%k %%l %%m %%n %%o %%p %%q %%r %%s %%t 
		)

	) 
	set /a lines+=1 
)
echo ---------------地址---------------
echo 地址1： %location%
echo 地址2：  %location2%
:ip/地址输出完成
echo ---------------信息---------------
echo %info%
echo ----------------------------------
echo 完成！（按任意键返回菜单）
pause > nul 
goto 其他功能

:查看文件详细信息
echo.
@echo off
setlocal enabledelayedexpansion
:start
cls
echo 请输入文件名（多文件可使用通配符，如test\*代表test中的所有文件）
echo 输入中不要有空格
set input=%~dp0\*
set /p input=你的选项：
if not exist saves\file_informations md saves\file_informations
for %%i in (%input%) do (
	set checking_file=%%i
	echo -----------------------------------------------
	echo 文件信息：
	echo 文件名：%%i
	for /f "usebackq tokens=1 delims= " %%i in (`busybox md5sum !checking_file!`) do echo 	md5:%%i
	for /f "usebackq tokens=1 delims= " %%i in (`busybox crc32 !checking_file!`) do echo 	crc32:%%i
	for /f "usebackq tokens=1 delims= " %%i in (`busybox sha1sum !checking_file!`) do echo 	sha1:%%i
	for /f "usebackq tokens=1 delims= " %%i in (`busybox sha3sum !checking_file!`) do echo 	sha3:%%i
	for /f "usebackq tokens=1 delims= " %%i in (`busybox sha256sum !checking_file!`) do echo 	sha256:%%i
	rem for /f "usebackq tokens=1 delims= " %%i in (`busybox sha512sum !checking_file!`) do echo 	sha512:%%i
	for /f "usebackq tokens=1 delims=:\" %%i in (`attrib !checking_file!`) do set command_output=%%i 
	set command_output=!command_output:~0,-2!
	echo !command_output! > cache\command_output.txt
	busybox printf "	文件其他属性："
	for /f "usebackq tokens=1 delims= " %%i in (`findstr /C:"R" cache\command_output.txt`) do busybox printf "只读 " 
	for /f "usebackq tokens=1 delims= " %%i in (`findstr /C:"A" cache\command_output.txt`) do busybox printf "存档 "
	for /f "usebackq tokens=1 delims= " %%i in (`findstr /C:"S" cache\command_output.txt`) do busybox printf "系统性 "
	for /f "usebackq tokens=1 delims= " %%i in (`findstr /C:"H" cache\command_output.txt`) do busybox printf "隐藏 "
	for /f "usebackq tokens=1 delims= " %%i in (`findstr /C:"I" cache\command_output.txt`) do busybox printf "无内容索引文件 "
	busybox printf "默认\n"
)
echo -----------------------------------------------
echo 完成！（按任意键返回菜单）
pause > nul
goto 其他功能
echo -----------------------------------------------

:运行powershell命令
cls
echo -----------------------------Powershell命令-----------------------------
echo 将会在3秒后打开powershell，输入exit就能返回工具箱了
echo.
busybox sleep 3
powershell
echo.
echo 完成！（按任意键返回菜单）
pause > nul
goto 其他功能

:随机生成字符
echo.
set input-strlength=8
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-strlength 设置为 [%%s] .\033[0m\n" "%input-strlength%"
)
set /p input-strlength=输入生成的随机数位数（默认为8位数）：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-strlength 设置为 [%%s] .\033[0m\n" "%input-strlength%"
)
set input-strcontent=0123456789abcdef
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-strcontent 设置为 [%%s] .\033[0m\n" "%input-strcontent%"
)
set /p input-strcontent=请输入随机生成时选取的字符（默认为十六进制）：
if "%debugmode%"=="true" (
	busybox printf "\033[1;46;37minput-strcontent 设置为 [%%s] .\033[0m\n" "%input-strcontent%"
)
for /F "usebackq delims=" %%i in (`helper random_string_generator %input-strlength% %input-strcontent%`) do echo 生成的随机数：& echo 	[%%i]
echo.
echo 完成！（按任意键返回菜单）
pause > nul
goto 其他功能

:千万别点
echo 浅浅发个疯（不会有事的，放心，自己会关掉）
busybox sleep 0.3
set crazy_times=0
echo msgbox "啊哈哈哈哈哈",32,"wdnmd" >cache\msgbox_crazy.vbs
echo @echo off >cache\cmd_crazy.bat 
echo color %defaultcolor%  >cache\cmd_crazy.bat 
set /a output_time=0
:设置窗口大小输出到疯子脚本
set /a output_time+=1
set /a crazy_style_line=%random%%%30+10
set /a crazy_style_column=%random%%%100+60
echo mode con cols=!crazy_style_column! lines=!crazy_style_line!  >>cache\cmd_crazy.bat
if !output_time! LEQ 50 goto 设置窗口大小输出到疯子脚本
echo exit >>cache\cmd_crazy.bat
:发疯循环
set /a crazy_times+=1
set /a crazy_style=%random%%%5+1
if !crazy_style! == 1 (
	if !noflashlight! == false (
		color %random:~0,2%
	) else (
		echo  %random% %random% %random% %random% %random% %random% | lolcat
	)
)
if !crazy_style! == 2 (
	cecho {\u0007}
)
if !crazy_style! == 3 (
	start cache\msgbox_crazy.vbs
)
if !crazy_style! == 4 (
	start cache\cmd_crazy.bat
)	
if !crazy_style! == 5 (
	echo 我疯了哈哈哈哈哈
)
if !crazy_times! GEQ 101 (
	del cache\msgbox_crazy.vbs
	taskkill /IM wscript.exe
	taskkill /IM cmd.exe
)
goto 发疯循环
::是的没错我疯了
