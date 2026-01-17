@echo off
cls
echo ------------------------------拓展包示例------------------------------
echo 这就是一个拓展包的模版了，接下来就介绍一下他的构成部分
echo data文件夹是用来放置配置文件的，里面是txt文件
echo 这是脚本部分，需要把data中的配置文件和这里的脚本改成同一个名字
echo 比如这东西叫做example.bat，那data文件夹里面的配置文件就叫example.txt
echo 但是已经有的文件名就不要用了，不然会炸掉的（毕竟还在测试）
echo 还有，一定，一定，一定要把这俩东西的编码改成ANSI！！！
echo 如果脚本需要用到文件在这里或者data文件夹里创建新文件夹就好，不要在这创建文件
echo 有一点要注意，拓展被启动后继承的命名空间不在这，在这个工具箱文件夹的根目录
echo 所以调用自己不要直接用名字，要用extensions\（脚本名）才行
echo ------------------------1/3页，按任意键继续------------------------
pause > nul
busybox sleep 0.01
echo 配置文件里面必须有以下几项，不然可能会加载不出来/出bug：
echo.
echo name=拓展名
echo author=作者
echo version=版本
echo description=描述
echo.
echo 然后如果需要定义在这里面的常量的话就只能在工具箱里面运行
echo 这时候就需要用到一个项：
echo.
echo force_start_mode=[0/1/2/3]
echo.
echo 0是无限制，1是禁止在窗口内启动，2是禁止在窗口外启动，3是禁止启动
echo 如果执行的不是类似于命令拓展的bat或者exe就输入1（比如安装驱动的exe）
echo 如果需要强制在窗口内启动就输入2（像这里就需要调用变量）
echo 一个示范：
echo.
echo force_start_mode=2
echo.
echo 这就是强制在窗口内部启动
echo ------------------------2/3页，按任意键继续------------------------
pause > nul
busybox sleep 0.01
echo 定义其他常量什么的话随便填，反正格式是A=B之类的就好，比如test_text=你好（？）
echo 读取的数据在工具箱里面的变量名是extension.（拓展包名）.（属性名）
echo 比如，这个示例的data文件夹里的文档有一个叫做test_text的属性
echo 那它就在变量extension.example.test_text里面，输出它的方法如下（见脚本）：
echo.
echo %extension.example.test_text%
echo.
echo 值得一提，用工具箱打开拓展包并运行的时候运行路径在文件夹的根目录里
echo 所以要用adb命令之类的东西的话直接用就好，比如这样（见bat脚本）
echo.
adb devices
echo.
echo 总之，有兴趣的话自己做一个拓展试试吧！
echo ------------------------3/3页，按任意键退出------------------------
pause > nul
exit