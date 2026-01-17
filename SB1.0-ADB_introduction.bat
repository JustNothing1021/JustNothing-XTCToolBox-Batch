::哇你竟然在看这个欸（虽然我也不知道你为什么要看）
::我一个人编程
::我家程序还蛮大的
::欢迎你们来我程序里♂van♂
::♂van♂累了就直接睡觉
::没问题的
::我常常帮助“翘程序”的人
@echo off
:SB1.0的教程-标签home
title PAQTDS_help-主界面
echo.
cls
echo ----------------------------------------------------------
echo PAQTDS_help_test v0.0.1
echo test版，暂未完工
echo ----------------------------------------------------------
echo 已经开放的选项：
echo 1.连接教程
echo 2.设备控制
echo 3.其他教程
echo 按0可退出
set whatnum=null
set /p whatnum=你的选项：
if "%whatnum%" == "1" (
	goto SB1.0的教程-标签1
)
if "%whatnum%" == "2" (
	goto SB1.0的教程-标签2
)
if "%whatnum%" == "0" (
	goto SB1.0的教程-标签exit
)
if "%whatnum%" == "3" (
	goto SB1.0的教程-标签3
)
if %whatnum% LSS 2147483647114514 (echo 你貌似输错了......（按任意键返回菜单）) else (echo fatal error)
pause
goto SB1.0的教程-标签home
:SB1.0的教程-标签1
title PAQTDS_help-主界面-连接教程
echo.
cls
echo ----------------------------关于连接设备------------------------------
echo 1.有线连接
echo 2.无线连接（需借助 USB 线）
echo 3.完全无线连接（无需借助 USB 线）[注：需要 root 权限]
echo 0返回上一级
set whatnum=null
set /p whatnum=你的选项：
if "%whatnum%" == "1" (
	goto SB1.0的教程-标签1-1
)
if "%whatnum%" == "2" (
	goto SB1.0的教程-标签1-2
)
if "%whatnum%" == "3" (
	goto SB1.0的教程-标签1-3
)
if "%whatnum%" == "0" (
	goto SB1.0的教程-标签home
)
if %whatnum% LSS 2147483647114514 (echo 你貌似输错了......（按任意键返回菜单）) else (echo fatal error)
pause
goto SB1.0的教程-标签1
:SB1.0的教程-标签1-1
title PAQTDS_help-主界面-连接教程-有线连接
echo.
cls
echo ----------------------------连接设备------------------------------
echo 运行指令:
echo adb devices
echo 一般会出现一下结果：
echo offline未连接/未响应
echo device:已连接（但不一定能操作）
echo no device:没有设备/模拟器
echo 异常输出：
echo 没有设备/模拟器连接成功:List of deices attached
echo 设备/模拟器未连接到adb或无响应:List of devices attached    xxxxx	offline
echo 确认Android 设备处于正常开机状态，USB 连接线和各种接口完好。Android 设备的开发者选项和 USB 调试模式已开启
echo 如果能看到 xxxxxx device 说明连接成功。
pause
goto SB1.0的教程-标签1
:SB1.0的教程-标签1-2
title PAQTDS_help-主界面-连接教程-无线连接
echo.
cls
echo ----------------------------无线连接------------------------------
echo 1.将 Android 设备与要运行 adb 的电脑连接到同一个局域网，比如连到同一个 WiFi
echo 2.将设备与电脑通过 USB 线连接
echo 3.应确保连接成功,可运行 adb devices 看是否能列出该设备
echo 4.让设备在 5555 端口监听 TCP/IP 连接,指令:SB1.0的教程-标签adb tcpip 5555
echo 5.找到设备的 IP 地址
echo 一般能在「设置」-「关于手机」-「状态信息」-「IP地址」找到
echo 或用
echo adb connect ^<^设备的IP地址（带端口号）^>^
命令来查看
echo 6.确认连接状态，然后运行:
echo adb devices
echo 如果能看到
echo ^<^IP^>^:^<^端口^>^ device
echo 说明连接成功。
pause
goto SB1.0的教程-标签1
:SB1.0的教程-标签1-3
title PAQTDS_help-主界面-连接教程-完全无线连接（无需借助 USB 线）
echo.
cls
echo ----------------------------完全无线连接------------------------------
echo 1.在 Android 设备上安装一个终端模拟器。已经安装过的设备可以跳过此步。推荐终端模拟器：
echo Terminal Emulator for Android Downloads
echo 2.将 Android 设备与要运行 adb 的电脑连接到同一个局域网，比如连到同一个WiFi
echo 3.打开 Android 设备上的终端模拟器，在里面依次运行命令:
echo su
echo setprop service.adb.tcp.port 5555
echo 如果能看到 
echo connected to ^<^ID^>^:^<^端口号^>^ 
echo 这样的输出则表示连接成功
pause
goto SB1.0的教程-标签1
:SB1.0的教程-标签2
title PAQTDS_help-主界面-设备控制
echo.
cls
echo ----------------------------设备控制------------------------------
echo 1.安装APK
echo 2.卸载应用
echo 3.清除应用数据与缓存
echo 4.清除应用数据与缓存
echo 5.查看前台 Activity
echo 6.查看正在运行的 Services
echo 7.查看应用详细信息
echo 8.查看应用安装路径
echo 9.启动应用/ 调起 Activity
echo 10.调起 Service
echo 11.停止 Service
echo 12.发送广播
echo 13.强制停止应用
echo 14.收紧内存
echo 15.文件管理
echo 16.复制电脑里的文件到设备
echo 17.模拟按键/输入
echo 18.查看日志
echo 19.查看设备信息
echo 20.设置
echo 21.实用功能
echo 22.重启（进入其他模式）
set whatnum=null
set /p whatnum=你的选项：
if "%whatnum%" == "1" (
	goto SB1.0的教程-标签2-1
)
if "%whatnum%" == "2" (
	goto SB1.0的教程-标签2-2
)
if "%whatnum%" == "3" (
	goto SB1.0的教程-标签2-3
)
if "%whatnum%" == "4" (
	goto SB1.0的教程-标签2-4
)
if "%whatnum%" == "5" (
	goto SB1.0的教程-标签2-5
)
if "%whatnum%" == "6" (
	goto SB1.0的教程-标签2-6
)
if "%whatnum%" == "7" (
	goto SB1.0的教程-标签2-7
)
if "%whatnum%" == "8" (
	goto SB1.0的教程-标签2-8
)
if "%whatnum%" == "9" (
	goto SB1.0的教程-标签2-9
)
if "%whatnum%" == "10" (
	goto SB1.0的教程-标签2-10
)
if "%whatnum%" == "11" (
	goto SB1.0的教程-标签2-11
)
if "%whatnum%" == "12" (
	goto SB1.0的教程-标签2-12
)
if "%whatnum%" == "13" (
	goto SB1.0的教程-标签2-13
)
if "%whatnum%" == "14" (
	goto SB1.0的教程-标签2-14
)
if "%whatnum%" == "15" (
	goto SB1.0的教程-标签2-15
)
if "%whatnum%" == "16" (
	goto SB1.0的教程-标签2-16
)
if "%whatnum%" == "17" (
	goto SB1.0的教程-标签2-17
)
if "%whatnum%" == "18" (
	goto SB1.0的教程-标签2-18
)
if "%whatnum%" == "19" (
	goto SB1.0的教程-标签2-19
)
if "%whatnum%" == "20" (
	goto SB1.0的教程-标签2-20
)
if "%whatnum%" == "21" (
	goto SB1.0的教程-标签2-21
)
if "%whatnum%" == "22" (
	goto SB1.0的教程-标签2-22
)
if "%whatnum%" == "0" (
	goto SB1.0的教程-标签home
)
if %whatnum% LSS 2147483647114514 (echo 你貌似输错了......（按任意键返回菜单）) else (echo fatal error)
pause
goto SB1.0的教程-标签2
pause
goto SB1.0的教程-标签home
:SB1.0的教程-标签2-1
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------安装 APK------------------------------
echo （啥也不是工具箱有自动安装功能，这里简单讲一讲就行了）
echo 命令：
echo adb install [参数（见后文）] ^<^安装包位置^>^

adb install 后面可以跟一些可选参数来控制安装 APK 的行为，可用参数及含义如下：
echo -l	          将应用安装到保护目录 /mnt/asec
echo -r	          允许覆盖安装
echo -t	          允许安装 AndroidManifest.xml 里 application 指定 android:testOnly="true" 的应用
echo -s	          将应用安装到 sdcard
echo -d	          允许降级覆盖安装
echo -g	          授予所有运行时权限
echo 运行命令后如果见到 Success 代表安装成功
echo 而如果状态为 Failure 则表示安装失败
echo PS: 安 装 的 文 件 是 .APK ， 不 是 .EXE
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-2
title PAQTDS_help-主界面-设备控制-卸载应用
echo.
cls
echo ----------------------------卸载应用------------------------------
echo 命令：
echo adb uninstall [-k（可选此参数，表示卸载应用但保留数据和缓存目录）] ^<^安装包包名^>^
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-3
title PAQTDS_help-主界面-设备控制-清除应用数据与缓存
echo.
cls
echo ----------------------------清除应用数据与缓存------------------------------
echo 命令：
echo adb shell pm clear ^<^安装包包名^>^
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-4
title PAQTDS_help-主界面-设备控制-查看前台Activity
echo.
cls
echo ----------------------------查看前台Activity------------------------------
echo 命令：
echo adb shell dumpsys activity activities | grep mFocusedActivity
echo 输出示例：
echo mFocusedActivity: ActivityRecord{8079d7e u0 com.cyanogenmod.trebuchet/com.android.launcher3.Launcher t42}
echo 其中的 com.cyanogenmod.trebuchet/com.android.launcher3.Launcher 就是当前处于前台的 Activity
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-5
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------查看正在运行的 Services------------------------------
echo 命令：
echo adb shell dumpsys activity services [^<^包名（可选，可指定查看与某个包名相关的 Services）^>^]
echo PS:不一定要给出完整的包名，比如运行 adb shell dumpsys activity services org.mazhuang，那么包名 echo org.mazhuang.demo1、org.mazhuang.demo2 和 org.mazhuang123 等相关的 Services 都会列出来。
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-6
title PAQTDS_help-主界面-设备控制-查看应用详细信息
echo.
cls
echo ----------------------------查看应用详细信息------------------------------
echo 命令：
echo adb shell dumpsys package ^<^包名^>^
echo 输出中包含很多信息，包括 Activity Resolver Table、Registered ContentProviders、包名、userId、安装后的文件资源代码等路径、版本信息、权限信息和授予状态、签名版本信息等。
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-7
title PAQTDS_help-主界面-设备控制-查看应用安装路径
echo.
cls
echo ----------------------------查看应用安装路径------------------------------
echo 命令:
echo adb shell pm path ^<^包名^>^
echo 然后会输出安装途径
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-8
title PAQTDS_help-主界面-设备控制-启动应用
echo.
cls
echo ----------------------------启动应用（调起 Activity）------------------------------
echo 命令:
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-9
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-10
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-11
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-12
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-13
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-14
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-15
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-16
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-17
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-18
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-19
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-20
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-21
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-22
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签2-1
title PAQTDS_help-主界面-设备控制-null
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签2
:SB1.0的教程-标签3
title PAQTDS_help-主界面-其他教程
echo.
cls
echo ----------------------------其他教程------------------------------
echo 1.adb --help翻译（极不靠谱）
set whatnum=null
set /p whatnum=你的选项：
if "%whatnum%" == "1" (
goto SB1.0的教程-标签3-1
)
:SB1.0的教程-标签3-1
title PAQTDS_help-主界面-其他教程
echo.
cls
echo ----------------------------null------------------------------
echo null
pause
goto SB1.0的教程-标签home
:SB1.0的教程-标签exit
echo 感谢使用！
echo （按任意键退出）
pause > nul  
exit