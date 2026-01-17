@echo off
setlocal enabledelayedexpansion
set showstartcompletedpercent=true
set numberofcontent=0
set numberofcontents=514 
set /a completed=numberofcontent*10000/numberofcontents 
:loop
set /a numberofcontent+=1
set /a completed=numberofcontent*10000/numberofcontents 
if "!showstartcompletedpercent!"=="true" (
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
	if "!logging!"=="true" (
		if !completed! LEQ 500 if !completed! GEQ 1 If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-0
		if !completed! LEQ 1000 if !completed! GEQ 501 If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-1
		if !completed! LEQ 1500 if !completed! GEQ 1001 If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-2
		if !completed! LEQ 2000 if !completed! GEQ 1501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-3
		if !completed! LEQ 2500 if !completed! GEQ 2001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-4
		if !completed! LEQ 3000 if !completed! GEQ 2501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-5
		if !completed! LEQ 3500 if !completed! GEQ 3001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-6
		if !completed! LEQ 4000 if !completed! GEQ 3501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-7
		if !completed! LEQ 4500 if !completed! GEQ 4001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-8
		if !completed! LEQ 5000 if !completed! GEQ 4501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-9
		if !completed! LEQ 5500 if !completed! GEQ 5001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-10
		if !completed! LEQ 6000 if !completed! GEQ 5501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-11
		if !completed! LEQ 6500 if !completed! GEQ 6001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-12
		if !completed! LEQ 7000 if !completed! GEQ 6501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-13
		if !completed! LEQ 7500 if !completed! GEQ 7001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-14
		if !completed! LEQ 8000 if !completed! GEQ 7501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-15
		if !completed! LEQ 8500 if !completed! GEQ 8001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-16
		if !completed! LEQ 9000 if !completed! GEQ 8501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-17
		if !completed! LEQ 9500 if !completed! GEQ 9001  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-18
		if !completed! LEQ 9999 if !completed! GEQ 9501  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-19
		if !completed! GEQ 10000  If not "%log_delay_command%"=="" (!log_delay_command!) & set date_time_raw=!date:~0,10!_!time! & for /f "usebackq tokens=1-3 delims= " %%i in (`echo !date_time_raw!`) do set date_time=%%i%%j%%k & start /MIN log -1 log_%log_number%.log !date_time! %log_level% main_script.bat %main_script_PID% %logging%  更新动画：阶段-读取tips_in_script.txt（!numberofcontent!/!numberofcontents:~0,-1!），进度-!completed:~0,2!.!completed:~2,2!，方块数量-20
	)
)
if !numberofcontent! LEQ !numberofcontents! goto loop
pause