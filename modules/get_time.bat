@echo off
if "%2"=="" (
	echo 获取当前时间。
	echo.
	echo 调用此模块的数据格式：
	echo.
	echo get_time [格式] [精准度]
	echo.
	echo 格式：
	echo	1 - YYYY_MM_DD_hh_mm_ss_ss
	echo	2 - YYYY-MM-DD_hh:mm:ss.ss
	echo	3 - YYYYMMDD_hhmmss.ss
	echo.
	echo 精准度：
	echo	1：到分钟；2：到秒钟；3：到秒钟后两位小数。
	echo.
	echo 举例：
	echo	gettime 2 2
	echo.
	if "%time:~0,1%"==" " (
		echo 设置变量：module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_0%time:~1,12%
	) else (
		echo 设置变量：module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_%time:~0,13%
	)
	goto exit
)		
if %2 == 3 (
	if %1 == 1 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_0%time:~1,1%_%time:~3,2%_%time:~6,2%_%time:~9,2%
		) else (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_%time:~0,2%_%time:~3,2%_%time:~6,2%_%time:~9,2%
		)
	)
	if %1 == 2 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_0%time:~1,15%
		) else (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_%time%
		)
	)
	if %1 == 3 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_0%time:~1,1%%time:~3,2%%time:~6,2%%time:~9,2%
		) else (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%%time:~9,2%
		)
	)
)
if %2 == 2 (
	if %1 == 1 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_0%time:~1,1%_%time:~3,2%_%time:~6,2%
		) else (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_%time:~0,2%_%time:~3,2%_%time:~6,2%
		)
	)
	if %1 == 2 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_0%time:~1,12%
		) else (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_%time:~0,13%
		)
	)
	if %1 == 3 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_0%time:~1,1%%time:~3,2%%time:~6,2%
		) else (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%%time:~6,2%
		)
	)
)
if %2 == 1 (
	if %1 == 1 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_0%time:~1,1%_%time:~3,2%
		) else (
			set module.get_time.time=%date:~0,4%_%date:~5,2%_%date:~8,2%_%time:~0,2%_%time:~3,2%
		)
	)
	if %1 == 2 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_0%time:~1,9%
		) else (
			set module.get_time.time=%date:~0,4%-%date:~5,2%-%date:~8,2%_%time:~0,10%
		)
	)
	if %1 == 3 (	
		if "%time:~0,1%"==" " (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_0%time:~1,1%%time:~3,2%
		) else (
			set module.get_time.time=%date:~0,4%%date:~5,2%%date:~8,2%_%time:~0,2%%time:~3,2%
		)
	)
)
:exit