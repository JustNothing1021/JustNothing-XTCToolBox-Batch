@echo off
set a=1
net session >nul 2>&1 || %1 mshta vbscript:CreateObject("Shell.Application").ShellExecute("cmd.exe","/c %~s0 ::","","runas",1)(window.close)&&exit
::前半段（被||分割）的部分如果没有管理员权限就会出现输出（STDERR类的"拒绝访问。"），然后就会执行后面的东西了
::然后用vbs里面的createobject来定义Shell（反正我没见过这个类名，我看过的只有Wscript.Shell）
::在用它打开cmd.exe来执行自己，再把第一个参数设置成::
::这样原来的这行代码就会变成一行注释，就不会被执行了（注意到前面的%1了吧）
::有一说一，想出这个方法的人真的是个天才
::不知道用powershell start-process会不会有用，但这东西看起来就不是很靠谱
::之前我用cmd来调用powershell启动一个名字有空格的文件，结果报错了
::所以我就去网上找了半天，然后找到了这个
::举一反三，就有了这个东西（虽然也不知道有没有用）
::%1 mstha vbscript:CreateObject("Wscript.Shell").Run(%~n0 ::")(window.close)&&exit
::可是看起来也不怎么靠谱的样子。。。。。
echo %a%
::变量也是不会丢失的，但缺点是传不了数据
::用shift命令应该研究一下的话有一点可能可以解决，但是还没试过，有时间研究研究吧
pause