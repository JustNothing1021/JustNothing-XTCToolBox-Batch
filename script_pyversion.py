# -*- coding: UTF-8 -*- 

# 记住，格式，格式！！！！！！！写好看点！！！！！！！！！！！！！！！！！！！！！！！！！！！
# 总之，不管你是不是开发者，都必须要知道一点：我要炸了（虽然我也不知道你为什么要看这个，我为什么要写这个）
# 对了，最好避免使用from ... import ...一类的东西，可能会出现找不到文件的情况（指在编译成exe的时候）

import cmath, sysconfig as sysconf, os, subprocess as subp, winsound, time, tkinter as tk, random, socket

import http, ftplib
                                                


# 这里是默认配置

global options, logpath, inputmsg, logging, windowcharwidth, debugmode, showeditor, showskillcontent, showstartcompletedpercent, firststart, \
       lastupdate, versionname, preloadtips, furtherstartinformation, startwithadmin
       
debugmode=False                     # debug模式，基本废置了
showskillcontent=False              # debug模式的一个附属项，没什么用
logging=True                        # 记录日志
firststart=True                     # 首次启动
lastupdate="2024/02/08_21:07:38"    # 最近更新时间
versionname="1.1.4"                 # 版本号
showstartcompletedpercent=True      # 显示加载动画
showeditor=True                     # 显示你知道吗的作者
preloadtips=False                   # 在启动时加载提示文本
furtherstartinformation=False       # 详细启动信息
startwithadmin=False                # 带管理员启动
windowcharwidth=70                  # 窗口宽度（单位为字符数量）

# 需要用户设置的配置

defaultcolor = "07"
noflashlight = True

# 这是工具箱的配置（不要乱改哈）
 
global options_file_name, adb_port, KB_in_1MB, MB_in_1GB, script_filename

script_filename = "script_pyversion.exe"                        # 工具箱的文件的名字
options_file_name = "options_python.ini"                        # 工具箱配置文件的名字
cache_path = "cache"                                            # 缓存文件夹的位置
data_path = "data"                                              # 数据文件夹的位置
data_setting_path = "%s\\defaultsettings_pyversion"%data_path   # 默认设置的配置文件夹的位置
adb_port = 5555                                                 # 工具箱默认重启手表无线连接的端口号
B_in_1KB  = 1024                                                # 1KB等于多少B
KB_in_1MB = 1024                                                # 1MB等于多少KB
MB_in_1GB = 1024                                                # 1GB等于多少MB


# 这里是特殊配置

global cecho_not_exist, cant_use_install_edxposed, loadedspecialtips, adb_features_broken, fh_features_broken, basic_features_broken, \
    running_on_win11, special_events

cecho_not_exist = False            # cecho(一个输出有色文字的命令拓展)不存在时为True
cant_use_install_edxposed = False  #  无法使用一键安装xposed
loadedspecialtips = False          # 加载了特殊提示
adb_features_broken   = False      # adb功能损坏
fh_features_broken    = False      # 刷机功能损坏
basic_features_broken = False      # 基础功能损坏
running_on_win11 = False           # 在WIN11上运行（自动识别）
special_events = []                # 此次启动的特殊事件


# 这些是在执行命令时要特别加的前/后缀

global adb_desired_device_sn

adb_desired_device_sn = ""         # 如果指定了连接某一个设备就会更改，比如 -s 127.0.0.1:1145


# 这些是需要读取的配置

global script_PID

if type(os.getpid()) == "list":
    script_PID = os.getpid()[0]
else:
    script_PID = os.getpid()

# 下面是函数



# 获取当前时间，直接print(gettime())就行，不举例了
def gettime():
    "获取当前时间，直接gettime()就可以了"
    looptime=0                   # 用来计算循环次数的变量，没什么用
    timestr=""
    timenumfloat=time.time()%1   # 计算时间的小数部分
    timenumfloat=str(int(timenumfloat*1000))
    if (len(timenumfloat)==1):timenumfloat="00%s"%timenumfloat
    if (len(timenumfloat)==2):timenumfloat="0%s"%timenumfloat # 补齐位数（3位），看着难受
    for timenum in time.localtime():
        timenum=str(timenum)
        if (len(timenum)<2):timenum="0%s"%timenum   # 补齐位数（2位）
        looptime+=1
        if looptime>=1 and looptime<=2:timestr="%s%s/"%(timestr,timenum)
        if looptime==3:timestr="%s%s_"%(timestr,timenum)
        if looptime>=4 and looptime<=5:timestr="%s%s:"%(timestr,timenum)
        if looptime==6:timestr="%s%s."%(timestr,timenum)
        if looptime==7:timestr="%s%s"%(timestr,timenumfloat)
    return(timestr)                              # 把值丢给函数调用者

starttime = time.time()
starttime_str = gettime()

# 这个和gettime()差不多，但是返回的时间是用下划线和数字组成的，用来保存文件
def gettimeforsavingname():
    "也是获取时间，但是是作为所记录的日志名的"
    looptime=0        
    timestr=""
    for timenum in time.localtime():
        timenum=str(timenum)
        if (len(timenum)<2):timenum="0%s"%timenum   # 补齐位数（
        looptime+=1
        if looptime>=1 and looptime<=2:timestr="%s%s_"%(timestr,timenum)
        if looptime==3:timestr="%s%s_"%(timestr,timenum)
        if looptime>=4 and looptime<=5:timestr="%s%s_"%(timestr,timenum)
        if looptime==6:timestr="%s%s"%(timestr,timenum)
    return(timestr)                              # 把值丢给函数调用者


# 执行速度测试，testtimes是循环次数，sendoutput是是否输出
# 返回值是每执行一次命令的时间（估计是个科学计数法的东西）
# 举例：execspeedtest(1000,True) -> 进行一千次gettime()函数的调用再算出速度，会有输出
def execspeedtest(testtimes:int=100, sendoutput:bool=True):
    "执行命令的速度测试，可以指定执行次数和是否输出，返回执行一次命令的毫秒数"
    starttime=time.time()
    writelog(script_filename,script_PID,0,"execspeedtest:开始测试，时间戳为%s"%(starttime))
    for i in range(testtimes):
        nowtime=gettime()
        if sendoutput==True:print("帧时间",nowtime)
    exectime=time.time()-starttime
    commandtime=round(exectime/testtimes,8)
    writelog(script_filename,script_PID,0,"execspeedtest:完成测试，共用时%s秒（%s秒/次）"%(exectime,commandtime))
    if sendoutput==True:print("执行",testtimes,"次耗费的时间：",exectime,"秒")
    if sendoutput==True:print("平均速度：",commandtime,"秒/次")
    return commandtime*1000


# 这个函数啊，就是闲的，弹钢琴（bushi）用的
# beepfreq1是八度，beepfreq2是音，duration是时长（ms）
# beepfreq2的定义是0是C，1是C#，依此类推
# 举例：playbeepsound(6,9,1000) -> 发出音调为6A的尖锐爆鸣声
def playbeepsound(beepfreq1:int=3, beepfreq2:int=9, duration:int=1000):
    "用Windows的命令发出指定频率的响声，第一个是八度，第二个是音高（半音），第三个是长度（毫秒）"
    freq = int((440 * (2**(beepfreq1-3)) * (1.059463094**(beepfreq2-9))))
    if freq >= 32767:freq=32767
    if freq <= 37:freq=37
    writelog(script_filename,script_PID,-2,"playbeepsound:发出频率为%d的尖锐爆鸣声，时长%s毫秒"%(freq,duration))
    winsound.Beep(freq,duration)


def exist(filepath:str):
    "用系统命令判定文件存不存在，存在就输出True，不然就是False"
    result = subp.run("""if exist "%cd%\\{}" (echo exist) else (echo notexist)""".format(filepath), \
        encoding="ANSI",capture_output=True,shell=True,text=True)
    if result.stdout=="exist\n":
        return True
    else:
        return False
    
    
# 读取一个写满了（变量名）=（值）的文本文件，编码是ANSI，比如example=True
# filepath是目录(str)，showpercent是展示进度(bool)，stagename是显示的阶段名称
# startstagepercent是加载开始的百分比数（int），endstagepercent就是加载结束的百分比数（也是int）
# 比如start是40，end是60，如果加载动画的话动画就会从40加载到60
# removespace是允许字符的中间和末尾出现空格，options.ini用yes，其他提示文本用no
# 返回的是一个字典，您自己解析去吧（研究了半天不想改了）
# 举个例子：options = readvariablefile("options.ini",True,"读取options.ini",20,80,True) -> 读取options.ini，加载从20到80的动画，移除项的空格然后
# 把读取的东西传给options
def readvariablefile(filepath:str=options_file_name, showpercent:bool=True, stagename:str="null", startstagepercent:int=0, \
    endstagepercent:int=100, removespace:bool=True):              # 布尔值一定要大写谢谢，不然会炸
    "读取一个配置文件，写满了<变量名>=<值>的文本文件，编码是ANSI，然后返回一个字典（转到定义可以看注释）"
    writelog(script_filename,script_PID,0,"readvariablefile:开始读取......")
    if showpercent == False: print(stagename)
    if exist(filepath):                                           # 前面定义过了（注释要写疯了啊喂）
        writelog(script_filename,script_PID,-2,"readvariablefile:打开文件：%s......"%filepath)
        reading_file = open(filepath,encoding="ANSI",mode="r")    # 读取文件，解码ANSI
        writelog(script_filename,script_PID,-2,"readvariablefile:读取文件......")
        content = reading_file.readlines()                        # 设置内容
        currentpercent = startstagepercent
        writelog(script_filename,script_PID,-2,"readvariablefile:重置进度......")
        if len(content) == 0:
            writelog(script_filename,script_PID,-2,"readvariablefile:这，这不对吧？读取的文件返回的长度为0？？可能是空文件，将会返回-1")
            return -1
        percentperline = (endstagepercent-startstagepercent)/len(content) # 计算每行的进度
        writelog(script_filename,script_PID,-2,"readvariablefile:设置每行的占比：%s"%(percentperline))
        lines = 0                                                 # 重置已经读取的行数
        output = {}
        for i in range(len(content)):                             # 遍历每一行
            currentpercent += percentperline                        # 增加进度
            lines += 1                                            # 当前的行数+1
            line_setting = content[i]                             # 设置正在读取的行的内容
            line_setting = str(line_setting)
            line_setting = line_setting.split("=",2)              # 同理，按照"="分割
            if showstartcompletedpercent == True:                                # 加载动画，True就执行
                writelog(script_filename,script_PID,-2,"readvariablefile:更新动画......")
                loadpercentui(currentpercent,stagename,lines,len(content)) # 加载动画
            else:
                pass                                                       # 留着以后可能会用
            if not len(line_setting) < 2:                         # 正常的在分割之后应该有两截
                prop = str(line_setting[0])                       # 属性名
                value = line_setting[1]
                value = value.split("\n",1)                       
                value = value[0]                                 # 值
            else:
                writelog(script_filename,script_PID,-2,"readvariablefile:该行[第%s行]格式不正确，跳过"%(i+1))
                continue                                          # 不完整的应该就是注释，直接跳过
            if removespace == True:value = value.split(" ",1)
            if removespace == True:value = value[0]               # 总之就是一堆乱七八糟的操作把换行符号和空格搞没了
            if value == "true" or value == "false" or value == "True" or value == "False":  
                if value == "true" or value == "false":value = value.capitalize()
                if value == "True":value = True
                else:value = False
                output[prop] = value                  # 如果值是true或false（没大写）就帮他把首字母大写了（我人多好）
                writelog(script_filename,script_PID,0,"readvariablefile:设置字典中的项目：%s:%s"%(prop,value))
            else:
                output[prop] = value                               # 其他的话就正常按照str设置就行
                writelog(script_filename,script_PID,0,"readvariablefile:设置字典中的项目：%s:%s"%(prop,value))
        writelog(script_filename,script_PID,-2,"readvariablefile:关闭文件......")
        reading_file.close()
        writelog(script_filename,script_PID,0,"readvariablefile:顺利完成！")
        return(output)
    else:
        writelog(script_filename,script_PID,3,"readvariablefile:啊这，指定的文件[%s]不存在......"%(filepath))
        return -1                                                          # 文件不存在就返回-1

        
# 加载动画，第一个参数是当前百分比，然后是阶段名，当前阶段已执行的步数，当前阶段总共的步数
# 很明显，就不举例子了
def loadpercentui(percent:float=0,stage:str="unknown",stagecurrent:any=0,stagetotal:any=0) -> None:
        "加载动画，可以自定义进度和阶段名（转到定义可以看注释）"
        writelog(script_filename,script_PID,-2,"loadpercentui:更新动画，百分比：%s，阶段：%s（%s/%s）"%(percent,stage,stagecurrent,stagetotal))
        os.system("cls")
        print("		启动进度    ")
        print("------------------------------------------") 
        print(" ",end="")
        if running_on_win11:
            for i in range((round(percent/2.5))):print("■",end="")       # win11要输出两个
        else:
            for i in range((round(percent/5))):print("■",end="")
        print()
        print("------------------------------------------")
        print("启动阶段：%s(%s/%s)"%(stage,stagecurrent,stagetotal))
        print("启动进度：%s%s"%(round(percent+0.0001,1),"%"))       # 不加一点小数他就不显示小数（气死我了）


# 给定一个配置字典，把配置信息输出到一个文件里（变量名=变量的形式）
# 参数：（配置信息字典，开头的文字（可输入null留空），输出的文件）
# 举个例子：writevariablefiles(options,"null",options.ini) -> 直接把options配置写进options.ini
def writevariablefiles(optionsict:dict,defaultstarttext:str="null",outputfile:str=options_file_name):
    "给定一个字典，将字典中的内容以<属性名>=<值>写到指定文件里面，返回值是配置文档的长度"
    writing_file = open(outputfile,mode="w+",encoding="ANSI")
    if defaultstarttext == "null":                   # 没有给定开头的参数时留空列表
        writelist = []
    else:
        writelist = ['%s\n'%defaultstarttext]               # 给了的话就把输入的东西作为列表的第一项
    looptime = 0
    for i in optionsict.keys():
            prop = str(i)
            value = str(optionsict[i])
            content = str("%s=%s\n"%(prop,value))
            writelist.append(str(content))
            looptime+=1
    writing_file.writelines(writelist)
    writing_file.close()
    return looptime                                    # 返回行数


# 在指定的文件里面写入文字，参数：（文件名，文本，编码方式，覆盖原文本），返回值为写入的字数
# 举个例子：writetextintofile("test.txt","唯独你没懂","ANSI",True) -> 在test.txt里面写入唯独你没懂，编码为ANSI，覆盖原文本
def writetextintofile(targetfile:str,text:str,encodingtype:str="ANSI",cover:bool=True,turnnumeric:bool=False):
    "在指定的文件里写入文字，可选择编码和覆盖方式"
    if turnnumeric:
        text = str(text)
        if text.count(".") == 1:
            trans0 = text.maketrans("","",".") 
            transstr = text.translate(trans0)
            if transstr.isdigit():
                text = float(text)
            if text%1 == 0:
                text = int(text)
    if cover == True:
        writing_file = open(targetfile,mode="w+",encoding=encodingtype)
    else:
        writing_file = open(targetfile,mode="a+",encoding=encodingtype)
    returncode = writing_file.write(str(text))
    writing_file.close()
    return returncode
    
# 更新配置用的，只会更新options.ini里面的东西
# 参数：（配置字典，操作（add-增加或修改/remove移除），更新的属性名，更新属性的值，更新文件的路径）
# 举个例子：updateoption(options,"add","newobject","wdnmd",options.int,"wdnmd") -> 在字典options中添加newobject为wdnmd，第一行增加"wdnmd"这行文本
# 并将现在的options写进options.ini
def updateoption(optionsict:dict, modification:str, prop:str, value, updatefilepath:str=options_file_name, textinfront:str="//最好不要动这里面的东西，不然可能会炸"):
    "指定一个配置字典，更新配置，增加，修改(modification=add)或者删除(modification=remove)项目,增加和移除项目返回值是当前配置信息的长度，删除返回的是原来所删除项目的值，输入错误返回-1"
    if modification == "add":
        optionsict[prop] = value
        writevariablefiles(optionsict,textinfront,updatefilepath)      
        return len(optionsict)
    elif modification == "remove":
        if prop in optionsict.keys():
            returnvalue = optionsict.pop(prop)
        else:
            returnvalue = -1
        writevariablefiles(optionsict,textinfront,updatefilepath)
        return returnvalue
    else:
        print("未知操作选项:%s"%(modification))
        return -1

# 读取一个文件的内容然后直接返回
# 举例：readtextinfile("text.txt","ANSI") -> 读取text.txt中的所有内容，编码为ANSI
def readtextinfile(filepath:str,encodingtype:str="ANSI"):
    "读取文件的内容，返回的是一个列表"
    if not exist(filepath): fatalerror("\tscript -> readtextinfile","来自函数readtextinfile：\n\t请求读取的文件不存在......这要我怎么搞？再运行就要炸了啊\n\t获取到的路径：%s"%(filepath))
    reading_file = open(filepath,mode="r",encoding=encodingtype)
    file_content = reading_file.readlines()
    reading_file.close
    return file_content

def parselines(inputlist:list,line:int=0):
    "指定一个读取的列表，可选返回指定行的字符或列表，line<=0即为返回所有行的列表"
    reading_line = 0
    return_list = []
    if line <= 0:   
        for reading_line in range(len(inputlist)):    
            return_list.append(inputlist[reading_line])
        return return_list
    else:
        for reading_line in range(len(inputlist)):
            if reading_line == line - 1:
                    return str(inputlist[reading_line])

    
def removespaceinfront(string:str):
    "把文本结尾的空格和换行符删掉(在读取文件时很有用)"
    string = str(string)
    while True:
        if string[-1:] == " ":
            string = string[0:-1]
        if string[-1:] == "\n":         # 冷知识：换行符是一个字符
            string = string[0:-1]
        if not ((string[-1:]==" " or string[-1:]=="\n") and (len(string)>0)):return str(string)

def readfiletotext(filepath:str,encodingtype:str="UTF-8"):
    "读取文件的内容，但返回的是一个字符串"
    if not exist(filepath): fatalerror("\tscript -> readtextinfile","来自函数readfiletotext：\n\t请求读取的文件不存在......这要我怎么搞？再运行就要炸了啊\n\t获取到的路径：%s"%(filepath))
    reading_file = open(filepath,mode="r",encoding=encodingtype)
    file_content = reading_file.read()
    reading_file.close
    return file_content


def readfiletovariable(path:str):
    "一键读取指定文件的文本并返回值，去除所有空格和换行符并直接返回值，读取单个文件专用（说白了就是懒得写）"
    content = readtextinfile(path)
    content = parselines(content,1)
    content = removespaceinfront(content)
    content = str(content)
    transstr = content
    if content.count(".") == 1:
        trans0 = content.maketrans("","",".") 
        transstr = content.translate(trans0)
    if transstr.isnumeric():
        content = float(content)
    else:
        pass                # 以后可能有用，别弄掉了
    return content

    
    
# ----------------------------------------------------------------------------------------
# ------------------------------------ 读取日志的配置 -------------------------------------
# ----------------------------------------------------------------------------------------
# logging:是否记录日志
# logname:日志保存的名字，当为"[default]"的时候直接以时间为名字
# logpath:日志记录的路径
# loglevel:日志记录等级，数字越多日志记录越详细
loglevel = readfiletovariable("%s\\logging\\logging_level.txt"%data_setting_path) # 日志记录等级，数字越大记录越详细
logname = readfiletovariable("%s\\logging\\log_name.txt"%data_setting_path)
if logname == "[default]":
    logpath = str(gettimeforsavingname()) # 先定义日志名
    logpath = "data\\log\\log_PV_%s.log"%logpath   # 日志路径
else:
    logpath = "data\\log\\log_PV_%s.log"%logname  # 日志路径
    
if  exist("%s\\logging\\logging_sign"%data_setting_path):      # 查看是否日志记录标志
    logging = True
if not exist("%s\\logging\\logging_sign"%data_setting_path): 
    logging = False
    
loglevel = readfiletovariable("%s\\logging\\logging_level.txt"%data_setting_path)
# ----------------------------------------------------------------------------------------
# ----------------------------------------------------------------------------------------

#写入取日志的函数，参数：（写入者，PID，信息类别，文本）
def writelog(writer:str=script_filename,writerPID:int=-1,msgtype:any=1,text:str="默认文本，别看了"):
    """在data\\log中写入名称为当前时间的日志，转到定义看注释\n
    关于msgtype参数所代表的信息类型：\n
    -2 -> 超级调试    ->loglevel大于等于3（超级超级详细的）\n
    -1 -> 详细调试    ->loglevel大于等于2（比较详细）\n
    0  -> 正常调试    ->loglevel大于等于1（相对于详细）\n
    1  -> 普通信息    ->loglevel大于等于0（正常）\n
    2  -> 警告信息    ->loglevel大于等于-1（只显示警告和更高级错误）\n
    3  -> 错误信息    ->loglevel大于等于-2（只显示错误和更高级错误）\n
    4  -> 致命错误    ->loglevel大于等于-3（只显示和更高级错误）\n
    其他->自定义文本  ->loglevel没有要求（不管怎么样都会显示）
    """
    if logging == True and exist("%s\\logging\\logging_sign"%data_setting_path):
        if writerPID == -1:
            writerPID = "未知"
        if not exist(logpath):
            subp.run("if not exist data\\log md data\\log", shell=True,text=False,capture_output=False)
            subp.run("echo 日志是Python记录的，比Bat好用的多（虽然前几行还是用命令行做的） > {}".format(logpath), shell=True,text=False,capture_output=False)
            # subp.run("echo 现在把信息类型都改成英文了，别问，问就是被排版逼的 >> {}".format(logpath), shell=True,text=False,capture_output=False)
            # 别想了，又改回去了
            subp.run("echo 格式：[时间]                            类型    记录者                      [PID]   信息>> {}".format(logpath), shell=True,text=False,capture_output=False)
        if len("%s[%s]"%(writer,writerPID)) > 28:
            writerlen = 28 - 2 - len(str(writerPID))
            writer = "%s..."%writer[0:writerlen]
            writer_and_PID = "%s[%s]"%(writer,writerPID)
        else:
            writer_and_PID = "%s[%s]"%(writer,writerPID)
        writer_and_PID = writer_and_PID.ljust(32," ")
        if msgtype == 1:
            if loglevel >=  0:writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"信息",writer_and_PID,text),"ANSI",False)
        elif msgtype == 2:
            if loglevel >= -1:writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"警告",writer_and_PID,text),"ANSI",False)
        elif msgtype == 3:
            if loglevel >= -2:writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"错误",writer_and_PID,text),"ANSI",False)
        elif msgtype == 4:
            if loglevel >= -3:writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"严重",writer_and_PID,text),"ANSI",False)
        elif msgtype == 0:
            if loglevel >= 1 :writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"调试",writer_and_PID,text),"ANSI",False)
        elif msgtype == -1:
            if loglevel >= 2 :writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"详细",writer_and_PID,text),"ANSI",False)
        elif msgtype == -2:
            if loglevel >= 3 :writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),"极详",writer_and_PID,text),"ANSI",False)
        else:
            writetextintofile(logpath,"[%s]   %s   %s%s\n"%(gettime(),msgtype,writer_and_PID,text),"ANSI",False)
        
# 写入速度测试，testtimes是循环次数，sendoutput是是否输出
# 返回值是每执行一次命令的时间（估计是个科学计数法的东西）
# 和execspeedtest没啥区别
# 举例：writespeedtest(1000,True) -> 进行一千次日志的写入再算出速度，会有输出
def writespeedtest(testtimes:int=100, sendoutput:bool=True):
    "写入文件的速度测试，可以指定执行次数和是否输出，返回执行一次命令的毫秒数，和execspeedtest差不多"
    starttime=time.time()
    for testedtimes in range(testtimes):
        nowtime=gettime()
        if sendoutput == True:print("帧时间",nowtime)
        writelog(script_filename,script_PID,1,"writespeedtest:执行测试：次数%d/%d"%(testedtimes,testtimes))
    exectime=time.time()-starttime
    if sendoutput == True:print("执行",testtimes,"次耗费的时间：",exectime,"秒")
    writelog(script_filename,script_PID,1,"writespeedtest:完成，耗费时间：%d秒"%exectime)
    commandtime=round(exectime/testtimes,8)*1000
    if sendoutput == True:print("平均速度：",commandtime,"毫秒/次")
    writelog(script_filename,script_PID,1,"writespeedtest:平均速度：%dms/次"%commandtime)
    return commandtime

# 就是加载主界面的功能界面的函数
# 参数：(标题，欢迎信息，功能列表（要是一个字典，形如{1:"功能1",2:"功能2"}），提示文本）
def loadmainmemu(title:str="主界面",welcometext:str="欢迎来到真的啥也不是啊的工具箱！", \
                 features:dict={1:"如果你在看这个，说明这代码又出特性了"},              \
                 tiptext:str="如果你在看这一段文本，说明代码又出问题了"):
    
    "加载主界面菜单，返回的是输入的值"
    current_connected_devices = []
    output = subp.getoutput("adb %s devices"%adb_desired_device_sn,encoding="UTF-8")
    if len(output) > 1:
        for device in output.splitlines()[1::1]:
            device = device.split("\t")[0]
            current_connected_devices.append(device)
    else:
        pass
    nowtime=gettime()
    writelog(script_filename,script_PID,-1,"loadmainmemu:加载菜单，数据：加载时间：%s，最近更新：%s，版本号%s，启动次数：%d，"%\
        (nowtime,lastupdate,versionname,startedtimes))
    writelog(script_filename,script_PID,-1,"loadmainmemu:连接设备：%s,特殊事件：%s"%(current_connected_devices,special_events))
    cls()
    fixlinewidth = round((windowcharwidth-len(title))/2)     # 标题文本左右两边的横杠的长度
    title = title.rjust(fixlinewidth + len(title),"-")
    title = title.ljust(windowcharwidth,"-")
    nowtime=nowtime[0:-4]
    print(title,"\n%s"%(welcometext),"\n加载时间：%s (这是第%d次启动了)"%(nowtime,startedtimes), \
        "\n最近更新：%s，版本号%s"%(lastupdate,versionname))
    if len(current_connected_devices) == 0:
        print("当前暂未连接设备，",end="")
    elif len(current_connected_devices) == 1:
        print("当前连接设备的序列号：%s，"%current_connected_devices[0],end="")
    else:
        print("当前连接了%s等%d个设备，"%(current_connected_devices[0],len(current_connected_devices)),end="")
    special_event_mainmenudisplay = "祝你破解顺利！"
    if "Nonecoldwind_birthday" in special_events:
        special_event_mainmenudisplay = "今天是十三怀旧的生日！"
    if "SB1.0_birthday" in special_events:
        special_event_mainmenudisplay = "今天是SB1.0的生日！"
    if "Justnothing_birthday" in special_events:
        special_event_mainmenudisplay = "今天是啥也不是的生日！"
    if "new_year" in special_events:
        special_event_mainmenudisplay = "今天是元旦节！"
    if "lunar_new_year" in special_events:
        special_event_mainmenudisplay = "今天是大年初一！"
    if "lantern_festival" in special_events:
        special_event_mainmenudisplay = "今天是元宵节！"
    print(special_event_mainmenudisplay)
    for i in range(windowcharwidth):print("-",end="")
    print()
    print("当前已经开放的功能：")
    for featurenum in features.keys():print("%d.%s"%(featurenum,features[featurenum]))
    print("注：输入0可以退出")
    for i in range(windowcharwidth):print("-",end="")
    print("\n一个小提示:",tiptext)
    for i in range(windowcharwidth):print("-",end="")
    print()
    writelog(script_filename,script_PID,1,"loadmainmemu:战术性延迟0.2秒......")
    time.sleep(0.2)
    inputtext = input("你的选项：")
    return inputtext
    
    
# 就是加载除了主界面以外的功能界面的函数
# 参数：(标题，功能描述，询问信息，功能列表（要是一个字典，形如{1:"功能1",2:"功能2"}的类型，提示文本（默认是返回上级的提示））
def loadfunctionmenu(title:str="子功能界面", description:str="这个功能还没有给定描述文本......",  \
        question:str="需要进行什么操作？", functions:dict={1:"如果你在看这个，说明这代码又出特性了"},  \
        tiptext:str="注：输入0可返回上一级"):
    
    "加载正常功能的菜单，不是主界面（两者要区分开）"
    fixlinewidth = round((windowcharwidth-len(title))/2)
    title = title.rjust(fixlinewidth + len(title),"-")
    title = title.ljust(windowcharwidth,"-")
    print("%s\n%s\n%s"%(title,description,question))
    for functionnum in functions.keys():print("%d.%s"%(functionnum,functions[functionnum]))
    print(tiptext)

def showmsgbox(title:str="信息", msg:str="好的非常棒，文本丢掉了", clearscreen:bool=True, showandexit:bool=False, \
        exitcode:int=0):
    "展示一个文本框，可选择是否清屏和是否在展示后退出，如果showandexit为True的话就需要指定exitcode"
    if clearscreen==True:os.system("cls")
    fixlinewidth = round((windowcharwidth-len(title))/2)
    title = title.rjust(fixlinewidth + len(title),"-")
    title = title.ljust(windowcharwidth,"-")
    print("%s\n%s"%(title,msg))
    if showandexit == True:
        for i in range(windowcharwidth):print("-",end="")
        print("\n（按任意键退出）")
        os.system("pause > nul")
        exit(exitcode)
    
        
def pause(showtext:any=True):
    "暂停，可以选择有没有文本提示或者自定义文本提示（因为真的不想打一大串指令了）"
    if showtext == True:
        print("（按任意键继续）")
    elif showtext == False:
        pass
    else:
        print(showtext)
    os.system("pause > nul")


def fatalerror(errorsender:str="script -> main",errorreason:str="未知错误，错误提出者没有给出任何信息......"):
    "致命错误，展示这个框后直接退出"
    os.system("cls")
    title = "出错了！"
    writelog(script_filename,script_PID,4,"由于以下错误，脚本无法继续运行了......")
    writelog(script_filename,script_PID,4,"出错部分：%s"%errorsender)
    writelog(script_filename,script_PID,1,"详细：")
    for errorreason_line in errorreason.splitlines(keepends=True):
        writelog(script_filename,script_PID,1,"\te%s"%errorreason_line)
    fixlinewidth = round((windowcharwidth-len(title))/2)-4
    title = title.rjust(fixlinewidth + len(title),"-")
    title = title.ljust(windowcharwidth-4,"-")
    print(title)
    print("\n出错的部分：")
    for i in range(windowcharwidth):print("-",end="")
    print("\n%s"%(errorsender))
    for i in range(windowcharwidth):print("-",end="")
    print("\n\n错误原因：")
    for i in range(windowcharwidth):print("-",end="")
    print("\n%s"%(errorreason))
    for i in range(windowcharwidth):print("-",end="")
    print("\n\n可以试着查看日志，它已经记录在了以下路径，说不定能找到问题\n[%s]\n(按任意键退出)"%(logpath))
    pause(showtext=False)
    exit(0)
    

def cecho(text:str):
    "输出带颜色的文字，语法看cecho /?的提示就行"
    if not exist("cecho.exe"):
        if cecho_not_exist == False:
            showmsgbox("警告","cecho.exe不存在，可能已经被移动或者删除了，将不会展示带特殊颜色的文字")
            writelog(script_filename,script_PID,2,"cecho:cecho.exe不见了......将不会展示有色文字")
            pause(showtext=True)
            cecho_not_exist = True
        print(text)
    else:
        subp.run("cecho %s"%(text),shell=True)

# text就是文本了，msgtype是信息类型，var是变量更改，cmd是执行命令，file是修改文件，err是错误
def debugtext(text:str="如果你在看这个，就代表sadbee作者又忘记填写文本了",msgtype:str="err"):
    if debugmode == True:
        if msgtype == "var":
            cecho("'{'90'}'%s'"%text)
        elif msgtype == "cmd":
            cecho("'{'A0'}'%s'"%text)
        elif msgtype == "file":
            cecho("'{'E0'}'%s'"%text)
        elif msgtype == "err":
            cecho("'{'C0'}'%s'"%text)
        else:
            pass
        
def cls():
    "清屏，简洁明了"
    os.system("cls")  
    
def choose(choices:list=["yes", "no"]) -> int:
    "让用户选择选项，返回项目的序号，如果都不符合就返回0，如果列表为空则返回-1"  
    if len(choices) == 0:
          writelog(script_filename,script_PID,2,"choose:给定的选择项目为空......将会直接返回-1")
          return -1
    else:
        writelog(script_filename,script_PID,-2,"choose:请求用户输入......")
        inputmsg = "null"
        inputmsg = input("你的选项：")
        writelog(script_filename,script_PID,-2,"choose:用户输入了[%s]"%(inputmsg))
        choicenum = 0
        for choice in choices:
            choice = str(choice)
            choicenum += 1
            if  inputmsg.upper() == choice.upper():
                writelog(script_filename,script_PID,-2,"choose:寻找到了符合要求的项目,将会返回%d"%(choicenum))
                return choicenum
        writelog(script_filename,script_PID,-2,"choose:没有符合要求的项目，将会返回0")
        return 0
    
def charinstr(inputstr:str,chars:str):
    "在inputstr里面只存在chars里面的字符的话返回True，不然就是False"
    if len(inputstr) == 0:
        return False
    for strchar in inputstr:
        if chars.find(strchar) == -1:
            return False
    return True

def randomstringgenerator(strpool:str="1234567890abcdef",strlen:int=8):
    "生成一串从strpool里面随机抽取并排列成一段strlen长度的随机字符（可能会重复）"
    returnstr = ""
    for i in range(strlen):
        returnstr = str("%s%s"%(returnstr,strpool[random.choice(range(len(strpool)))]))
    return returnstr

def exit(exitcode:int=0):
    "直接退出，可以指定返回码"
    os._exit(exitcode)
    
def runcommand(args:str="adb.exe start-server",encodingtype="UTF-8",showoutput=True,adbcommandfocusondevice:bool=True,
               returnexitcode:bool=False,writeinlog:bool=True):
    """运行命令，返回输出或者返回码，可以选择是否展示输出\n
对了，不要用wait-for-device的shell命令，不然可能会出错，用waitforadbdevice()"""
    processid = -1
    global adb_desired_device_sn
    if True:
        command_name = args.split(" ")[0]
        if not exist(command_name) and not exist("%s.exe"%(command_name)) and not exist("%s.bat"%(command_name)):   # 运行的就是一个Windows命令
            completedprocess = subp.run(args,encoding=encodingtype,capture_output=True,shell=True)
            commandoutput = "%s%s"%(completedprocess.stdout,completedprocess.stderr)
            commandoutput = removespaceinfront(commandoutput)
            commandexitcode = completedprocess.returncode
            if writeinlog:
                if writeinlog:writelog(script_filename,script_PID,"输出","runcommand:运行一般windows命令[%s]......"%(args))
                if writeinlog:writelog(script_filename,script_PID,"输出","runcommand:输出")
                if writeinlog:writelog(command_name,script_PID,"输出","runcommand:-----------------------------------------")
                if not commandoutput == "":
                    commandoutput_lines = commandoutput.splitlines()
                    for commandoutput_line in commandoutput_lines:
                        if writeinlog:writelog(command_name,-1,"输出","\t%s"%(commandoutput_line))
                        if showoutput == True:print(commandoutput_line)
                else:
                    if writeinlog:writelog(script_filename,script_PID,"输出","\t(无输出)")
                if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")

        else:
            while True:
                if exist("%s.exe"%(command_name)):
                    command_name = "%s.exe"%(command_name)
                elif exist("%s.bat"%(command_name)):
                    command_name = "%s.bat"%(command_name)
                if writeinlog:
                        processid = getprocessid(command_name)
                        if processid == -1:
                            processid = getprocessid("%s.exe"%command_name)
                        if processid == -1:
                            processid = getprocessid("%s.bat"%command_name)
                        if type(processid) == "list":
                            processid = processid[0]
                        if not str(processid).find("[") == -1:
                            processid = str(processid).split(",")[0][1:]


                args_split = args.split(" ")
                argnum = 0
                args_deleted_adb = ""
                adb_shell_args = ""
                running_adb_shell_command = False
                for arg in args_split:
                    if not argnum == 0:
                        args_deleted_adb =  "%s %s"%(args_deleted_adb,arg)
                    if running_adb_shell_command:
                        adb_shell_args = "%s %s"%(adb_shell_args,arg)
                    if (argnum == 1) and (arg == "shell"):      # 运行的是adb shell命令
                        running_adb_shell_command = True
                    argnum += 1

                if command_name == "adb.exe" and adbcommandfocusondevice == True and not adb_desired_device_sn == "":   # 是adb聚焦命令
                    if running_adb_shell_command:
                        if writeinlog:writelog(command_name,processid,0,"runcommand:开始运行，类型为adb shell命令（已选择设备）。")
                        writetextintofile("%s\\running_shell_command.txt"%cache_path,adb_shell_args,encodingtype)
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行的shell命令:[%s]，写入[%s]"%(adb_shell_args,
                            "%s\\running_shell_command.txt"%cache_path))
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行命令:[adb %s shell < %s\\running_shell_command.txt > %s\\command_output.txt 2>&1]"%\
                            (adb_desired_device_sn,cache_path,cache_path))
                        completedprocess = subp.run("adb %s shell < %s\\running_shell_command.txt > %s\\command_output.txt 2>&1"%\
                            (adb_desired_device_sn,cache_path,cache_path)
                            ,encoding=encodingtype,capture_output=True,shell=True) # adb shell聚焦命令
                        
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:输出:")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                        commandoutput = "%s%s"%(completedprocess.stdout,completedprocess.stderr)
                        if commandoutput == "" or commandoutput.isspace():
                            commandoutput_read = str(readfiletotext("%s\\command_output.txt"%cache_path))
                            commandoutput = commandoutput_read
                        commandexitcode = 0
                        if not commandoutput == "":
                            commandoutput_lines = commandoutput.splitlines()
                            for commandoutput_line in commandoutput_lines:
                                if writeinlog:writelog(command_name,processid,"输出","\t%s"%commandoutput_line)
                                if showoutput == True:print(commandoutput_line)
                        else:
                            if writeinlog:writelog(command_name,processid,"输出","\t(无输出)")
                            if writeinlog:writelog(command_name,processid,2,"runcommand:运行shell命令时没有检测到输出")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")

                    else:
                        if writeinlog:writelog(command_name,processid,0,"runcommand:开始运行，类型为一般adb命令（已选择设备）。")  
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行命令:[adb %s%s]"%(adb_desired_device_sn,args_deleted_adb))         
                        completedprocess = subp.run("adb %s%s"%(adb_desired_device_sn,args_deleted_adb),  # adb一般聚焦命令
                            encoding=encodingtype,capture_output=True,shell=True)
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:输出:")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                        commandoutput = "%s%s"%(completedprocess.stdout,completedprocess.stderr)
                        commandoutput = removespaceinfront(commandoutput)
                        commandexitcode = completedprocess.returncode
                        if not commandoutput == "":
                            commandoutput_lines = commandoutput.splitlines()
                            for commandoutput_line in commandoutput_lines:
                                if writeinlog:writelog(command_name,processid,"输出","\t%s"%commandoutput_line)
                                if showoutput == True:print(commandoutput_line)
                        else:
                            if writeinlog:writelog(command_name,processid,"输出","\t(无输出)")
                    if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                else:
                    if running_adb_shell_command and command_name == "adb.exe":
                        if writeinlog:writelog(command_name,processid,0,"runcommand:开始运行，类型为adb shell命令（未选择设备）。")
                        writetextintofile("%s\\running_shell_command.txt"%cache_path,adb_shell_args,encodingtype)
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行的shell命令:[%s]，写入[%s]"%(adb_shell_args,
                            "%s\\running_shell_command.txt"%cache_path))
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行命令:[adb shell < %s\\running_shell_command.txt > %s\\command_output.txt 2>&1]"%\
                            (cache_path,cache_path))
                        completedprocess = subp.run("adb shell < %s\\running_shell_command.txt > %s\\command_output.txt 2>&1"%\
                            (cache_path,cache_path),encoding=encodingtype,capture_output=True,shell=True)      # 没选择设备的shell命令
                        commandoutput = "%s%s"%(completedprocess.stdout,completedprocess.stderr)
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:输出:")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                        if commandoutput == "" or commandoutput.isspace():
                            commandoutput_read = str(readfiletotext("%s\\command_output.txt"%cache_path))
                            commandoutput = commandoutput_read
                        commandexitcode = 0
                        if not commandoutput == "":
                            commandoutput_lines = commandoutput.splitlines()
                            for commandoutput_line in commandoutput_lines:
                                if writeinlog:writelog(command_name,processid,"输出","\t%s"%commandoutput_line)
                                if showoutput == True:print(commandoutput_line)
                        else:
                            if writeinlog:writelog(command_name,processid,"输出","\t(无输出)")
                            writelog(command_name,processid,2,"runcommand:运行shell命令时没有检测到输出")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                    else:
                        if writeinlog:writelog(command_name,processid,0,"runcommand:开始运行，类型为adb命令/一般命令拓展（未选择设备）。")
                        if writeinlog:writelog(command_name,processid,0,"runcommand:运行命令:[%s]"%(args))  
                        completedprocess = subp.run(args,encoding=encodingtype,capture_output=True,shell=True)  # 一般命令/ADB无聚焦命令
                        commandoutput = "%s%s"%(completedprocess.stdout,completedprocess.stderr)
                        commandoutput = removespaceinfront(commandoutput)
                        commandexitcode = completedprocess.returncode
                        if not commandoutput == "":
                            commandoutput_lines = commandoutput.splitlines()
                            for commandoutput_line in commandoutput_lines:
                                if writeinlog:writelog(command_name,processid,"输出","\t%s"%commandoutput_line)
                                if showoutput == True:print(commandoutput_line)
                        else:
                            if writeinlog:writelog(command_name,processid,"输出","\t(无输出)")
                        if writeinlog:writelog(command_name,processid,"输出","runcommand:-----------------------------------------")
                        

                if not commandoutput.find("more than one device/emulator") == -1:
                        while True:
                            showmsgbox("警告","你现在连接了超过一个设备......需要指定要进行操作的设备才能继续",False)
                            if writeinlog:writelog(script_filename,script_PID,2,"runcommand:当前有超过一个连接，将会让用户进行操作（连接设备）")
                            print("\n检测当前连接......")
                            if writeinlog:writelog(script_filename,script_PID,1,"runcommand:检测当前连接......")
                            output = runcommand("adb devices","UTF-8",False,False)
                            output = output.splitlines()
                            print("\n当前连接的设备：")
                            if len(output) == 2:
                                if writeinlog:writelog(script_filename,script_PID,1,"runcommand:只有一个ADB设备，可能是刚刚拔掉了？")
                                print("当前只连接了一个设备......刚刚断开连接了？")
                                if writeinlog:writelog(script_filename,script_PID,1,"当前的ADB设备：%s"%output[1])
                                print("当前连接的设备：%s"%output[1])
                                break

                            elif len(output) > 2:
                                if writeinlog:writelog(script_filename,script_PID,1,"runcommand:设备多于一个，将会进入选择界面。")
                                print("检测到了多个设备连接，下面是列表：")
                                if writeinlog:writelog(script_filename,script_PID,1,"runcommand:当前连接的设备列表：")
                                devlist_dict = {}
                                for devicenum in range(1,len(output)):
                                    if writeinlog:writelog(script_filename,script_PID,1,"%d.%s"%(devicenum,output[devicenum]))
                                    print("%d.%s"%(devicenum,output[devicenum]))
                                    exec('global choose_num_%s'%devicenum)
                                    exec('choose_num_%s = output[devicenum]'%devicenum)
                                    devlist_dict["choose_num_%d"%devicenum] = output[devicenum]
                                print("reset.重置选择的设备（就是取消当前聚焦的设备）")
                                if not (adb_desired_device_sn == "" or adb_desired_device_sn.isspace()):
                                    print("当前选择的设备：%s"%adb_desired_device_sn.split(" ")[1])
                                print("\n那么你想要操作的是哪一个设备？（输入代码就行）")
                                if writeinlog:writelog(script_filename,script_PID,1,"runcommand:请求用户选择设备代号......")
                                choose_device_num = input("你的选项：")
                                if not choose_device_num.isdigit():
                                    if choose_device_num.upper() == "RESET":
                                        print("正在重置......")
                                        adb_desired_device_sn = ""
                                        print("设置完成！")

                                        break
                                    else:
                                        if writeinlog:writelog(script_filename,script_PID,1,"runcommand:输入不正确，重新输入......")
                                        print("你输入的内容不正确......请求重新输入")
                                else:
                                    if "choose_num_%s"%choose_device_num in devlist_dict: # 判断这东西存不存在
                                        choosed_device_desc = devlist_dict["choose_num_%s"%choose_device_num]
                                    if choosed_device_desc == "" or choosed_device_desc == None:
                                        if writeinlog:writelog(script_filename,script_PID,1,"runcommand:他输入的设备代号不存在，重新输入......")
                                        print("当前输入的设备代号不存在......请求重新输入")
                                    else:
                                        choosed_device_sn = str(output[int(choose_device_num)]).split("\t")[0]
                                        if writeinlog:writelog(script_filename,script_PID,1,"runcommand:选择的设备：%s"%choosed_device_sn)
                                        print("选择的设备：%s"%choosed_device_sn)
                                        adb_desired_device_sn = "-s %s"%choosed_device_sn
                                        print("设置完成！")
                                        del choosed_device_desc
                                        pause()
                                        print("将会继续执行命令......")
                                        print("---------------------------------")
                                        break

                            else:
                                print("（暂无）\n")
                                if writeinlog:writelog(script_filename,script_PID,1,"当前暂未连接设备......")
                                print("\n当前暂无设备连接......你把设备都断开了？")
                                pause()
                                print("将会继续执行命令......")
                                print("---------------------------------")
                                break
                elif not commandoutput.find("no devices/emulators found") == -1:
                    if writeinlog:writelog(script_filename,script_PID,2,"runcommand:执行命令时断开连接......将会在按任意键后重新开始")
                    print("设备断开连接了......在连接设备后按任意键继续")
                    pause(False)
                elif not commandoutput.find("device offline") == -1:
                    if writeinlog:writelog(script_filename,script_PID,2,"runcommand:执行命令时离线......将会在按任意键后重新开始")
                    print("设备离线了......在重新连接设备按任意键继续")
                    pause(False)
                elif not commandoutput.find("error: closed") == -1:
                    if writeinlog:writelog(script_filename,script_PID,2,"runcommand:执行命令时端口关闭......将会在按任意键后重新开始")
                    print("设备关闭了......在重新连接设备按任意键继续")
                    pause(False)
                elif "device still authorizing" in commandoutput:
                    if writeinlog:writelog(script_filename,script_PID,2,"runcommand:执行命令时设备仍在授权中......将会在按任意键后重新开始")
                    print("设备还在授权......将会在0.5秒后重试")
                    time.sleep(0.5)
                else:
                    break
        if returnexitcode:
            return commandexitcode
        else:
            return removespaceinfront(commandoutput)


def getprocessid(imagename:str="svchost.exe",fi:str=""):
    """获得一个固定imagename的进程的PID（如果有多个会返回一串列表）,fi可以指定其他的筛选条件，比如/fi "imagename ne wininit.exe"之类的，如果没有这个进程就返回-1 """
    getprocessoutput = subp.getoutput("""tasklist /fi "imagename eq %s" /nh %s"""%(imagename,fi))
    getprocessoutput = getprocessoutput.splitlines()
    if len(getprocessoutput) > 0:
        output_list = []
        for output_line in getprocessoutput:
            output_line_list = output_line.split(" ")
            for text in output_line_list:
                if text.isdigit():
                    outputPID = int(text)
                    output_list.append(outputPID)
                    break
        if len(output_list) == 0:
            return -1
        elif len(output_list) == 1:
            return output_list[0]
        else:
            return output_list
    else:
        return -1

def isipv4address(ipaddr:str="127.0.0.1:5555"):
    "判断输入的东西是不是一个ipv4地址(虽然没什么很大的用)"
    ipaddr = ipaddr.split(":")
    if len(ipaddr) > 2:return False
    ip = ipaddr[0]
    if len(ipaddr) == 2:
        port = ipaddr[1]
        if not port.isdigit():
            return False
        else:
            if not (int(port) >= 0 and int(port) <= 65535):
                return False
            
    ip_split = ip.split(".")    
    if not len(ip_split) == 4: 
        if ip.upper() == "LOCALHOST":return True
        return False
    for ip_num in ip_split:
        if not ip_num.isdigit():
            return False
        else:
            ip_num = int(ip_num)
            if not(ip_num >= 0 and ip_num <= 255):
                return False
        return True
    return False

def isvariable(variablename:str="Myvariable"):
    "判断变量有没有被定义，执行可能需要挺长时间，不建议用太多"
    if variablename in locals().keys():
        return True
    else:
        return False

def waitforadbdevice(showtext:bool=True,showerrormode:bool=True):
    "等待直到adb设备连接，不建议乱用（不然整个脚本就会卡住）"
    writelog(script_filename,script_PID,0,"waitfordevice:等待设备连接......")
    if showtext == True:print("等待设备连接......")
    if showerrormode:
        while True:
            commandoutput = subp.getoutput("adb %s devices"%adb_desired_device_sn)
            if not commandoutput.find("offline") == -1:
                print("设备离线了......试着重新连接一次？（按任意键继续）")
                writelog(script_filename,script_PID,0,"waitfordevice:设备离线，等待重新连接......")
                pause(False)
                continue

            elif not commandoutput.find("unauthorized") == -1:
                print("设备没授权......试着把设备重启一下？（按任意键继续）")
                writelog(script_filename,script_PID,0,"waitfordevice:设备未授权，等待重新连接......")
                pause(False)
                continue

            elif len(commandoutput.splitlines()) == 1:
                print("设备没连接......请将设备连接到电脑上（按任意键继续）")
                writelog(script_filename,script_PID,0,"waitfordevice:设备未连接，等待连接......")
                pause(False)
                continue

            elif "authorizing" in commandoutput:
                writelog(script_filename,script_PID,0,"waitfordevice:执行命令时设备仍在授权中，将会在按任意键后重新链接......")
                print("设备还在授权......稍微等待一小会吧（按任意键继续）")
                pause(False)
                continue

            elif len(commandoutput.splitlines()) > 1 and "device" in commandoutput == -1:
                break

    else:
        os.system("adb %s wait-for-device devices >nul 2>&1"%adb_desired_device_sn)
    writelog(script_filename,script_PID,0,"waitfordevice:已找到设备，开始执行......")
    print("已找到设备，开始执行......")

def removecharinlist(inputlist:list,removestr:str="") -> list:
    "移除inputlist中所有为removestr的项目"
    return_list = []
    for string in inputlist:
            if not string == removestr:
                return_list.append(string)
    return return_list

def getprop(attrname:str="ro.build.type") -> str:
    "用ADB命令获取build.prop的属性的值"
    return runcommand("adb shell getprop %s"%attrname,"UTF-8",writeinlog=False,showoutput=False)


#######################################################################################################
######################################一条不怎么好看的分割线#############################################
########################################################################################################


while True:
    
    # 咳咳，下面就是正文了
    
    # 切换一下标题
    os.system("title 真的啥也不是啊的工具箱-正在启动")
    writelog(script_filename,script_PID,1,"工具箱，启动！(时间为%s,%s)"%(starttime,starttime_str))


    # 将已经启动的次数增加1
    startedtimes = readfiletovariable("%s\\started_times.txt"%data_setting_path)
    writelog(script_filename,script_PID,1,"读取%s\\started_times.txt作为启动次数......"%data_setting_path)
    startedtimes_str = str(startedtimes)
    trans0 = startedtimes_str.maketrans("","",".")
    transstr = startedtimes_str.translate(trans0)
    if transstr.isnumeric() == False:          # 文件没了/空了就重置启动次数为1
        writelog(script_filename,script_PID,3,"启动次数记录文本中的内容无效......将会重置启动次数为1.0")
        showmsgbox("错误","记录启动次数的文本文档损坏了......将会重置为第一次启动（按任意键继续）")
        os.system("pause > nul")
        startedtimes = 1.0
    else:
        startedtimes += 1.0
    writelog(script_filename,script_PID,1,"这是第%d次启动了，加油，不要爆炸"%(startedtimes))
    writetextintofile("%s\\started_times.txt"%data_setting_path,startedtimes) # 保存数据ww


    # 切换代码页（不然乱码，烦得要死）
    writelog(script_filename,script_PID,1,"切换代码页到936（ANSI）......")
    result = os.system("chcp 936")
    if result == 1:
        showmsgbox("警告","代码页切换失败......可能会出现未知问题")
        print("(按任意键继续)")
        os.system("pause > nul")
        writelog(script_filename,script_PID,2,"代码页切换失败，可能会出现未知问题......")
    else:
        writelog(script_filename,script_PID,1,"代码页切换完成。")
    # 如果系统信息未知就获取一下系统版本
    if not exist("%s\\not_running_on_WIN11"%data_setting_path) and not exist("%s\\running_on_WIN11"%data_setting_path):
        writelog(script_filename,script_PID,1,"获取当前运行的windows版本......")
        loadpercentui(0.0,"获取系统信息",1,1)
        windows_system_info = subp.getoutput("systeminfo /FO CSV",encoding="ANSI")
        windows_version = windows_system_info.splitlines()[1].split(",")[1]
        if windows_version.find("Windows 11") == -1:
            writelog(script_filename,script_PID,1,"当前运行的不是win11，写入%s\\not_running_on_WIN11......"%data_setting_path)
            writetextintofile("%s\\not_running_on_WIN11"%data_setting_path,"别看了，你很正常\nWIN11的加载进度显示不好，方块也是半角（只占一个字符大小）")
        else:
            writelog(script_filename,script_PID,1,"当前运行的是win11，写入%s\\running_on_WIN11......"%data_setting_path)
            writetextintofile("%s\\running_on_WIN11"%data_setting_path,"WIN11的加载进度显示不好，方块也是半角（只占一个字符大小）,所以只能和别的区分开了")

    if exist("%s\\running_on_WIN11"%data_setting_path):
        writelog(script_filename,script_PID,1,"%s\\running_on_WIN11存在，设置为在win11上运行......"%data_setting_path)
        running_on_win11 = True
    else:
        writelog(script_filename,script_PID,1,"%s\\running_on_WIN11不存在，设置为不在win11上运行......"%data_setting_path)
        running_on_win11 = False

    # 同步当前路径到指定文件
    currentdirectory = subp.getoutput("echo %cd%")
    writelog(script_filename,script_PID,1,"同步当前路径(%s)至文件extensions\\data\\current_directory(1/2)......"%(currentdirectory))
    loadpercentui(0.0,"同步路径",1,2)
    writetextintofile("extensions\\data\\current_directory",currentdirectory,"ANSI",cover=True)
    writelog(script_filename,script_PID,1,"同步路径至文件modules\\current_directory(2/2)......")
    loadpercentui(0.1,"同步路径",2,2)
    writetextintofile("modules\\current_directory",currentdirectory,"ANSI",cover=True)

    checkfiles = False

    writelog(script_filename,script_PID,1,"开始读取%s......"%options_file_name)

    # 寻找预加载提示文本的标志文件
    loadpercentui(0.2,"预读文件",1,1)
                
    if exist("%s\\pre-load_tip_text_sign"%data_setting_path):  
        writelog(script_filename,script_PID,1,"此次需要读取提示文本。")
        if exist("%s\\check_file_sign"%data_setting_path):
            writelog(script_filename,script_PID,1,"此次启动会检查文件。")
            tips_num = readfiletovariable("%s\\number_of_skills.txt"%data_setting_path)     # tips_in_script.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"tips_in_script.txt中的项目数：%d"%(tips_num)) 
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)   # 配置文档中文本行数的总和
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d"%(options_file_name%options_num))
            file_num = readfiletovariable("%s\\number_of_files.txt"%data_setting_path)     # file_list.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"file_list.txt中的项目数：%d"%(file_num)) 
            file_percent = file_num + 3
            tips_percent = round((100 - file_percent) * tips_num / (options_num + tips_num))
            options_percent = 100 - tips_percent - file_percent         
            writelog(script_filename,script_PID,-1,"%s,file_list.txt,tips_in_script.txt的占比：%d:%d:%d"%(options_file_name,options_percent,file_percent,tips_percent)) 
        else:
            writelog(script_filename,script_PID,1,"此次启动不会检查文件。")
            tips_num = readfiletovariable("%s\\number_of_skills.txt"%data_setting_path)     # tips_in_script.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"tips_in_script.txt中的项目数：%d"%(tips_num)) 
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)   # 配置文档中文本行数的总和
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d"%(options_file_name,options_num))
            tips_percent = round(100*tips_num/(options_num+tips_num))
            options_percent = 100 - tips_percent       
            writelog(script_filename,script_PID,-1,"%s,tips_in_script.txt的占比：%d:%d"%(options_file_name,options_percent,tips_percent)) 
    else:
        writelog(script_filename,script_PID,1,"此次启动不需要读取提示文本。")
        if exist("%s\\check_file_sign"%data_setting_path):
            writelog(script_filename,script_PID,1,"此次启动会检查文件。")
            loadedtips = False
            file_num = readfiletovariable("%s\\number_of_files.txt"%data_setting_path)     # file_list.txt中文本行数的总和
            file_percent = file_num + 3
            options_percent = 100 - file_percent
        else:
            writelog(script_filename,script_PID,1,"此次启动不会检查文件。")
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d（占比100）"%(options_file_name,options_num))
            options_percent = 100 
               
    # 设置主界面的小提示文本
    writelog(script_filename,script_PID,1,"设置提示文本......")
    a_little_tip_main_1 = "其实这些选项只需要输入数字回车就行"
    a_little_tip_main_2 = "在主界面输入某些特殊内容可能触发彩蛋（比如开发者的生日）"
    a_little_tip_main_3 = "功能号代码的格式为主功能号-次功能号-...，依此类推"
    a_little_tip_main_4 = "用功能7-10-2关闭日志能提升速度，但建议打开（我可以修bug，日志在data\\log里面）"
    a_little_tip_main_5 = "真的啥也不是啊是个fvv（说实话在你知道吗里也提到过）"

    # 可以自己加项目，但是项目的总和要写在下面
    numberoftips = 5

    # 设置特殊的小提示文本
    a_little_tip_christmas_special =             "今天是圣诞节！Merry Christmas！"
    a_little_tip_new_year_special =              "今天是元旦节！元旦节快乐！"
    a_little_tip_lunar_new_year_special =        "今天是大年初一！祝全家春节快乐团圆，迎接新的一年！"
    a_little_tip_stay_up_late_special =          "熬夜可不是个好习惯哦，早点睡吧！"
    a_little_tip_lantern_festival_special =      "今天是元宵节，不打算吃点汤圆什么的吗？（我南方人，不知道北方吃什么）"
    a_little_tip_tree_planting_day_special=      "今天是植树节，但就算不去植树也可以保护环境，比如随手关灯之类的"
    a_little_tip_fools_day_special =             "愚人节快乐！"
    a_little_tip_tomb_sweeping_day_special=      "是清明节，该探望一下祖先了吧"
    a_little_tip_labour_day_special =            "今天是劳动节，但不管在哪一天都不能忽略劳动者们的贡献"
    a_little_tip_teenager_day_special =          "今天是青年节 - 属于我们的节日！"
    a_little_tip_mothers_day_special =           "今天是母亲节，不去给她点祝福什么的吗？"
    a_little_tip_childrens_day_special =         "儿童节！如果你还在12岁或者以下的话，儿童节快乐！"
    a_little_tip_dragon_boat_festival_special=   "端午安康！（我总不能说快乐吧）"
    a_little_tip_weather_cooling_special =       "最近天气将会变冷，注意一下保暖，小心着凉了！"
    a_little_tip_fathers_day_special =           "今天是父亲节，去给他一个祝福吧！"
    a_little_tip_partys_day_special =            "今天是建党节，如果平时有兴趣可以去博物馆或者在网络上了解党的历史"
    a_little_tip_weather_heating_special =       "最近天气将会变热，注意一下穿着和避暑，身体最重要！"







    
    
    # 读取配置文档
    loadpercentui(0.4,"读取%s"%options_file_name,0,0)
    nowtime = time.time()
    writelog(script_filename,script_PID,1,"开始读取%s，时间戳:%s"%(options_file_name,nowtime))
    options = readvariablefile(options_file_name,True,"读取%s"%options_file_name,0,options_percent,True)
    if options == -1:                               # 配置文档不存在时
        writelog(script_filename,script_PID,3,"聪明，%s不见了，将会询问用户是否修复"%options_file_name)
        showmsgbox("出错了！","文件夹中的%s（配置文件）不见了......\n需要修复它来重新启动，但是所有数据将会重置。"%options_file_name)
        print("需要继续吗？（输入yes继续，其他取消）")
        inputmsg = str(input("你的选项："))
        if inputmsg.upper() == "YES":
            writelog(script_filename,script_PID,1,"开始修复%s......"%options_file_name)
            fixoptions = {'debugmode': False, 'showskillcontent': True, 'logging': True, 'firststart': True, \
                'lastupdate': '2024/02/05_16:46:02', 'versionname': '1.1.4', 'showstartcompletedpercent': True, \
                'showeditor': True, 'preloadtips': False, 'furtherstartinformation': True, \
                'startwithadmin': False, 'checkfiles': False}
            updateoption(fixoptions,"add","firststart",True,options_file_name,"//这东西先前炸过一次（鬼晓得什么原因）\n//修复时间：%s(%s)"%(time.time(),gettime()))
            writelog(script_filename,script_PID,1,"修复完成！")
            print("修复完成，按任意键重新启动应该就可以了（大概吧）")
            os.system("pause > nul")
            continue
        else:
            print("行吧，那么按任意键退出")
            os.system("pause>nul")
            exit(0)
    else:                 
        loadpercentui(options_percent,"解析数据",1,1)                         
        for i in options.keys():                    # 解析字典并赋值的一个样式，可以参考一下
                prop = str(i)
                value = options[i] 
                if value == True or value == False:
                    command = str("%s=%s"%(prop,value))         
                else:
                    value = str(value)
                    command = str("%s='%s'"%(prop,value))
                exec(command)
                
    readoptionstime = time.time() - nowtime         # 计算时间
    readoptionspeed = len(options)/readoptionstime  # 计算读取速度
    writelog(script_filename,script_PID,1,"读取%s完毕，%s秒内读取了%s条（%s条/秒）"% \
        (options_file_name,readoptionstime,len(options),readoptionspeed))


    # 修改标志文件和options.ini不同步的情况

    # 检查文件的配置
    if checkfiles == True and (not exist("%s\\check_file_sign"%data_setting_path)):
        writelog(script_filename,script_PID,1,"检查到%s中检查文件的设置为True但是没有出现标志文件，将会添加......"%options_file_name)
        writetextintofile("%s\\check_file_sign"%data_setting_path,"根据%s中的设置临时改动，时间：%s(%s)"%(options_file_name,time.time(),gettime()))
        
    elif checkfiles == False and exist("%s\\check_file_sign"%data_setting_path):
        writelog(script_filename,script_PID,1,"检查到%s中检查文件的设置为False但是出现了标志文件，将会移除......"%options_file_name)
        os.remove("%s\\check_file_sign"%data_setting_path)

    # 预读取提示文本的配置
    if preloadtips == True and (not exist("%s\\pre-load_tip_text_sign"%data_setting_path)):
        writelog(script_filename,script_PID,1,"检查到%s中读取文本提示的设置为True但是没出现标志文件，将会添加......"%options_file_name)
        writetextintofile("%s\\pre-load_tip_text_sign"%data_setting_path,"根据%s中的设置临时改动，时间：%s(%s)"%(options_file_name,time.time(),gettime()))
        
    elif preloadtips == False and exist("%s\\pre-load_tip_text_sign"%data_setting_path):
        writelog(script_filename,script_PID,1,"检查到o%s中读取文本提示的设置为False但是出现了标志文件，将会移除......"%options_file_name)
        if exist("%s\\pre-load_tip_text_sign"%data_setting_path):os.remove("%s\\pre-load_tip_text_sign"%data_setting_path)
        
        
        
    # 重新更新启动进度的计算
    loadpercentui(options_percent,"更新启动进度",1,1)
    if preloadtips == True: 
        writelog(script_filename,script_PID,1,"更新配置，此次需要读取提示文本......")
        if checkfiles == True:
            writelog(script_filename,script_PID,1,"更新配置，此次启动将会检查文件......")
            tips_num = readfiletovariable("%s\\number_of_skills.txt"%data_setting_path)     # tips_in_script.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"tips_in_script.txt中的项目数：%d"%(tips_num)) 
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)   # 配置文件中文本行数的总和
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d"%(options_file_name,options_num))
            file_num = readfiletovariable("%s\\number_of_files.txt"%data_setting_path)     # file_list.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"file_list.txt中的项目数：%d"%(file_num)) 
            file_percent = file_num + 3
            tips_percent = round((100 - file_percent) * tips_num / (options_num + tips_num))
            options_percent = 100 - tips_percent - file_percent         
            writelog(script_filename,script_PID,-1,"%s,file_list.txt,tips_in_script.txt的占比：%d:%d:%d"%(options_file_name,options_percent,file_percent,tips_percent)) 
        else:
            writelog(script_filename,script_PID,1,"更新配置，此次启动不会检查文件......")
            tips_num = readfiletovariable("%s\\number_of_skills.txt"%data_setting_path)     # tips_in_script.txt中文本行数的总和
            writelog(script_filename,script_PID,-1,"tips_in_script.txt中的项目数：%d"%(tips_num)) 
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)   # 配置文件中文本行数的总和
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d"%(options_file_name,options_num))
            tips_percent = round(100*tips_num/(options_num+tips_num))
            options_percent = 100 - tips_percent       
            writelog(script_filename,script_PID,-1,"%s,tips_in_script.txt的占比：%d:%d"%(options_file_name,options_percent,tips_percent)) 
    else:
        writelog(script_filename,script_PID,1,"更新配置，此次启动不需要读取提示文本......")
        if checkfiles == True:
            writelog(script_filename,script_PID,1,"更新配置，此次启动会检查文件......")
            loadedtips = False
            file_num = readfiletovariable("%s\\number_of_files.txt"%data_setting_path)     # file_list.txt中文本行数的总和
            file_percent = file_num + 3
            options_percent = 100 - file_percent
        else:
            writelog(script_filename,script_PID,1,"更新配置，此次启动不会检查文件......")
            options_num = readfiletovariable("%s\\number_of_props.txt"%data_setting_path)
            writelog(script_filename,script_PID,-1,"%s中的项目数：%d（占比100）"%(options_file_name,options_num))
            options_percent = 100     


    if checkfiles == True:
        nowtime = time.time()
        writelog(script_filename,script_PID,1,"开始校验文件，当前时间：%s(%s)"%(time.time(),gettime()))
        loadpercentui(options_percent,"校验文件(单文件夹)",1,7)
        print("校验文件夹：%s\\"%data_path)
        writelog(script_filename,script_PID,-1,"校验文件：%s\\"%data_path)
        # 当data文件夹不存在时
        if not exist("%s\\"%data_path):
            writelog(script_filename,script_PID,4,"%s文件夹不见了，脚本将会无法运行，退出......"%data_path)    
            showmsgbox("出错了！","%s文件夹不见了.....\n无法继续启动，可以从原下载地址下载一次补全文件再来启动"%data_path,True,True,1)

        loadpercentui(options_percent+0.5,"校验文件(单文件夹)",2,7)
        print("校验文件夹：%s\\"%cache_path)
        writelog(script_filename,script_PID,-1,"校验文件：%s\\"%cache_path)
        # 当cache文件夹不存在时
        if not exist("%s\\"%cache_path):
            writelog(script_filename,script_PID,2,"cache文件夹不见了，将会重新创建，但可能会出现未知问题......")    
            showmsgbox("警告","%s文件夹不见了.....\n这可能会使脚本出现未知问题，已经重新创建原来的目录（按任意键继续启动）"%data_path)
            os.mkdir("cache")
            writetextintofile("%s\\fixed","最近修复过一次，时间：%s(%s)"%(cache_path,time.time(),gettime()))
            os.system("pause > nul")

        loadpercentui(options_percent+1,"校验文件(单文件夹)",3,7)
        print("校验文件：backups\\")  
        writelog(script_filename,script_PID,-1,"校验文件：backups\\")
        # 当backups文件夹不存在时
        if not exist("backups\\"):
            writelog(script_filename,script_PID,3,"backups文件夹不见了，将会重新创建，所有备份文件可能已经丢失......")   
            os.mkdir("backups")
            writetextintofile("backups\\fixed","最近修复过一次，时间：%s(%s)"%(time.time(),gettime()))
            showmsgbox("警告","backups文件夹不见了.....\n所有备份文件已经丢失，已经重新创建原来的目录（按任意键继续启动）")
            os.system("pause > nul")

        loadpercentui(options_percent+1.5,"校验文件(单文件夹)",4,7)
        print("校验文件：edxposed\\")
        writelog(script_filename,script_PID,-1,"校验文件：edxposed\\")
        # 当edxposed文件夹不存在时
        if not exist("edxposed\\"):
            writelog(script_filename,script_PID,3,"edxopsed文件夹不见了，将会无法使用一键安装edxposed功能......")   
            showmsgbox("警告","edxposed文件夹不见了.....\n一键安装edxposed功能将不可用（按任意键继续启动）")
            cant_use_install_edxposed = True            # 设置一键安装edxposed不可用
            os.system("pause > nul")

        loadpercentui(options_percent+2,"校验文件(单文件夹)",5,7)
        writelog(script_filename,script_PID,-1,"校验文件：extensions\\")
        print("校验文件：extensions\\")
        # 当extensions文件夹不存在时
        if not exist("extensions\\"):
            writelog(script_filename,script_PID,3,"extensions文件夹不见了，所有拓展包可能已经丢失.....")
            os.mkdir("extensions")
            writetextintofile("extensions\\fixed","最近修复过一次，时间：%s(%s)"%(time.time(),gettime()))
            showmsgbox("警告","extensions文件夹不见了......\n已经重新创建目录，但是所有拓展包已经丢失（按任意键继续启动）")
            os.system("pause > nul")
            
        loadpercentui(options_percent+2.5,"校验文件(单文件夹)",6,7)
        print("校验文件：systrace\\")  
        writelog(script_filename,script_PID,-1,"校验文件：systrace\\")
        # 当systrace文件夹不存在时
        if not exist("systrace\\"):
            writelog(script_filename,script_PID,3,"systrace文件夹不见了，可能会出现未知问题.....")
            os.mkdir("systrace")
            writetextintofile("systrace\\fixed","最近修复过一次，时间：%s(%s)"%(time.time(),gettime()))
            showmsgbox("警告","systrace文件夹不见了......\n已经重新创建目录，问题不是很大，但以后更新可能会出现未知问题（按任意键继续启动）")
            os.system("pause > nul")  

        loadpercentui(options_percent+3,"校验文件(单文件夹)",7,7)
        print("校验文件：saves\\")
        writelog(script_filename,script_PID,-1,"校验文件：saves\\")
        # 当saves文件夹不存在时
        if not exist("saves\\"):
            writelog(script_filename,script_PID,3,"saves文件夹不见了，所有保存数据已经丢失......")
            os.mkdir("saves")
            writetextintofile("saves\\fixed","最近修复过一次，时间：%s(%s)"%(time.time(),gettime()))
            showmsgbox("警告","saves文件夹不见了......\n已经重新创建了目录，所有保存的数据可能已经丢失（按任意键继续启动）")
            os.system("pause > nul")  
            
        # 校验其他文件
        file_list = readtextinfile("data\\file_list.txt","ANSI")
        writetextintofile("%data_setting_path\\number_of_files.txt"%data_setting_path,len(file_list))
        add_file_percent = (file_percent-3) / len(file_list)
        bootpercent = options_percent + 3
        checked_file_num = 0
        missed_file_num = 0
        missed_file = {}
        for reading_file_num in range(len(parselines(file_list))):
            bootpercent += add_file_percent
            checked_file_num += 1
            checking_file = str(parselines(file_list,reading_file_num+1))
            checking_file = checking_file.split(";",4)                      # 在里面按照分号分割（可以自己去看看那个文本文档） 
            checking_file_name = checking_file[0]                           # 文件名
            loadpercentui(bootpercent,"校验文件(单文件)",checked_file_num,len(file_list)) # 加载动画
            print("校验文件：%s"%(checking_file_name))                       # 输出校验的文件名
            writelog(script_filename,script_PID,-1,"校验文件：%s"%(checking_file_name))
            checking_file_desc = checking_file[1]                           # 文件描述（description，懒得写了）
            checking_file_dangernum = checking_file[2]                      # 文件丢失的风险指数
            checking_file_disabledfunc = checking_file[3]                   # 损坏的功能代号，刷机=1，adb=2，基本功能=4，可以叠加的
            checking_file_disabledfunc = checking_file_disabledfunc[0]      # 因为损坏功能代号只有一位数，所以只取第一位就好
            if not exist(checking_file_name):
                writelog(script_filename,script_PID,2,"检查到文件丢失：%s"%checking_file_name) 
                missed_file_num += 1
                missed_file[checking_file_name] = "%s,%s,%s"%(checking_file_desc,checking_file_dangernum,checking_file_disabledfunc)
                # 上面那一行就是在丢失文件的字典中丢失文件名的项的的值为(描述，风险值，损坏功能号)
        total_danger_num = 0
        file_name_display = ""
        if missed_file_num >= 1:
            for file_name in missed_file.keys():    # 遍历所有丢失文件列表的项目
                file_settings = str(missed_file[file_name]).split(",",3)
                file_desc = file_settings[0]
                file_dangernum = file_settings[1]
                total_danger_num += int(file_dangernum)
                file_disabledfunc = int(file_settings[2])
                file_disabledfunc_text = ""
                if file_disabledfunc == 0:file_disabledfunc_text = "对整体功能影响不大\n"
                while file_disabledfunc >= 1:
                    if file_disabledfunc >= 4:
                        file_disabledfunc_text = "%s可能影响工具箱基本功能\n"%file_disabledfunc_text
                        file_disabledfunc -= 4
                        basic_features_broken = True
                    if file_disabledfunc >= 2:
                        file_disabledfunc_text = "%s可能影响使用adb的功能\n"%file_disabledfunc_text
                        file_disabledfunc -= 2
                        adb_features_broken = True
                    if file_disabledfunc >= 1:
                        file_disabledfunc_text = "%s可能影响使用刷机的功能\n"%file_disabledfunc_text
                        file_disabledfunc -= 1
                        fh_features_broken = True
                if not file_name_display == "null":
                    file_name_display = str("\n%s-------------------------------------\n文件名：%s\n描述：%s\n危险系数：%s\n%s"    \
                        %(file_name_display,file_name,file_desc,file_dangernum,file_disabledfunc_text))
            writelog(script_filename,script_PID,2,"经分析后得到文件丢失的总共风险值为%d"%total_danger_num) 
        else:
            writelog(script_filename,script_PID,1,"经检查，在根目录无文件丢失")
        checkfiletime = time.time() - nowtime
        writelog(script_filename,script_PID,1,"文件检查完成，总共时间：%s"%checkfiletime)
        checkfilespeed = len(file_list) / checkfiletime
        writelog(script_filename,script_PID,1,"校验文件完毕，%s秒内读取了%s条（%s条/秒）"% \
            (checkfiletime,len(file_list),checkfilespeed))

    # 调整日志记录开关的状态
    if logging == True:
        if not exist("%s\\logging\\logging_sign"%data_setting_path): 
            writetextintofile("%s\\logging\\logging_sign"%data_setting_path,"由于不同步临时变更，时间：%s(%s)"%(time.time(),gettime()))
        writelog(script_filename,script_PID,1,"logging为True，添加logging_sign(有了也没事)") 
    else:
        os.remove("%s\\logging\\logging_sign"%data_setting_path)
        writelog(script_filename,script_PID,1,"logging为不True，移除logging_sign") 

    if exist("%s\\first_start_sign"%data_setting_path): # 首次启动标志
        firststart = True
        writelog(script_filename,script_PID,1,"first_start_sign存在，此次为第一次启动。")
    else:
        if firststart == True:
            writetextintofile("%s\\first_start_sign"%data_setting_path,"由于不同步临时变更，时间：%s(%s)"%(time.time(),gettime()))
            writelog(script_filename,script_PID,1,"first_start_sign不存在，但在%s中firststart为True，所以此次可能为第一次启动。"%options_file_name)
        else:
            writelog(script_filename,script_PID,1,"first_start_sign不存在，%s中firststart也为False，所以此次不为第一次启动。"%options_file_name)

    writetextintofile("%s\\number_of_props.txt"%data_setting_path,len(options))

    if firststart == True:writelog(script_filename,script_PID,1,"首次启动，跳过读取提示文本")
    if preloadtips == True and firststart == False:
        nowtime = time.time()
        writelog(script_filename,script_PID,1,"开始读取tips_in_script.txt，时间戳:%s"%(nowtime))
        tips = readvariablefile("data\\tips_in_script.txt",True,"读取tips_in_script.txt",100-tips_percent,100,False)
        if tips == -1:                               # 提示文本不存在时
            writelog(script_filename,script_PID,3,"没有检测到tips_in_script.txt，将会通知用户")
            showmsgbox("警告","data\\tips_in_script.txt不见了......\n可能会出现某些未知问题（懒得去探索那些bug）")
            os.system("pause>nul")
        else:                                           
            for i in tips.keys():
                    prop = str(i)
                    value = tips[i] 
                    if value == True or value == False:
                        command = str("%s=%s"%(prop,value))         
                    else:
                        value = str(value)
                        command = str("%s='%s'"%(prop,value))
                    exec(command)
        readtipstime = time.time() - nowtime         # 计算时间
        readtipspeed = len(tips)/readtipstime  # 计算读取速度
        writelog(script_filename,script_PID,1,"读取tips_in_script.txt完毕，%s秒内读取了%s条（%s条/秒）"% \
            (readtipstime,len(tips),readtipspeed))
    else:
        writelog(script_filename,script_PID,1,"preloadtips=False，将会移除pre-load_tip_text_sign")
        if exist("%s\\pre-load_tip_text_sign"%data_setting_path):os.remove("%s\\pre-load_tip_text_sign"%data_setting_path)

    if checkfiles == True and missed_file_num >= 1:
        showmsgbox("警告","检测到当前在脚本所在根目录有以下文件丢失:\n%s-------------------------------------\n\n文件数量总计：%d\n风险系数总计：%d\n试着将丢失的文件下载回来，\
问题可能会得到解决。\n（按任意键继续启动）"%(file_name_display,missed_file_num,total_danger_num))
        writelog(script_filename,script_PID,1,"已经向用户展示丢失文件列表")
    boottotaltime = time.time() - starttime
    if checkfiles == True and missed_file_num >= 1:pause(showtext=False)

    if firststart == True:  # 第一次启动时
        writelog(script_filename,script_PID,1,"首次启动，重置用户设置......")
        writelog(script_filename,script_PID,1,"重置启动次数......")
        startedtimes = 0.0
        writetextintofile("%s\\started_times.txt"%data_setting_path,"0.0")
        writelog(script_filename,script_PID,1,"重置运行系统版本的设置......")
        if exist("%s\\running_on_WIN11"%data_setting_path):os.remove("%s\\running_on_WIN11"%data_setting_path)
        if exist("%s\\not_running_on_WIN11"%data_setting_path):os.remove("%s\\not_running_on_WIN11"%data_setting_path)
        writelog(script_filename,script_PID,1,"重置无线连接记录......")
        writetextintofile("%s\\wireless_adb_ip.txt"%data_setting_path,"unknown")
        writelog(script_filename,script_PID,1,"重置关闭日志记录的提示设置为始终显示......")
        writetextintofile("%s\\turn_off_logging_tip.txt"%data_setting_path,"show")
        writelog(script_filename,script_PID,1,"重置缺失文件的提示设置为始终显示......")
        writetextintofile("%s\\file_missing_tip.txt"%data_setting_path,"show")
        writelog(script_filename,script_PID,1,"进入设置和用前须知")
        writelog(script_filename,script_PID,1,"展示前言......")
        cls()
        notice = readtextinfile("data\\notice.txt")
        print("--------------------前言--------------------")
        for text in notice:
            print(text,end="")
        pause(showtext=True)
        print("--------------------初入--------------------")

        print("在开始使用以前，需要了解一些关于你的信息\nemmm......你是否有光敏性癫痫病史？（输入yes为是，no为否，默认为是，不分大小写）\
\n小提示：输入文本的时候需要在输入完以后按一下回车（Enter）键脚本才会继续运行\n如果发现按了按键却没有显示输入内容可以试着点击一次\
命令窗口后再输入")
        writelog(script_filename,script_PID,1,"调查用户偏好：有没有光敏性癫痫？？")
        choosenum = choose(["yes","no"])    
        if not choosenum == 2:
            writelog(script_filename,script_PID,1,"好吧看来他有。。。将变量noflashlight设置为True......")
            print("了解了，接下来这个程序不会有高频的彩色闪烁\n我真的不想摊上事，谢谢你的理解")  
            noflashlight = True  
            updateoption(options,"add","noflashlight",True)
            updateoption(options,"add","firststart",False)
            os.remove("%s\\first_start_sign"%data_setting_path)  
        else:
            writelog(script_filename,script_PID,1,"并没有，将变量noflashlight设置为False......")
            print("了解了，接下来这个程序将会在需要强调的地方适当闪烁\n我怕某些人没有注意到那些需要强调的地方\n\
所以，谢谢你的理解") 
            noflashlight = False
            updateoption(options,"add","noflashlight",False)
            updateoption(options,"add","firststart",False)
            os.remove("%s\\first_start_sign"%data_setting_path)
        pause(showtext=True)
        print("""--------------------------------------------
请设置工具箱显示的颜色（设置的好看着舒服点）
输入的值应当为两个数字/字母，第一个对应背景，第二个对应前景（文字的颜色）
以下是可以输入的数字，例如黑底白字输入07(字母可以是小写)
    0 = 黑色       8 = 灰色
    1 = 蓝色       9 = 淡蓝色
    2 = 绿色       A = 淡绿色
    3 = 浅绿色     B = 淡浅绿色
    4 = 红色       C = 淡红色
    5 = 紫色       D = 淡紫色
    6 = 黄色       E = 淡黄色
    7 = 白色       F = 亮白色
如果不输入或者输入错误的值将会在启动前恢复黑底白字
--------------------------------------------""")
        while True:
            inputmsg = str(input("你的选项："))
            if charinstr(inputmsg.upper(),"1234567890ABCDEF") == False:
                print("输入的字符不正确，将会重新输入......")
                continue
            if len(inputmsg) < 2:
                print("输入的是一个一位数，将会以它作为文本颜色，背景为黑色")
                inputmsg = "0%s"%(inputmsg)
            elif len(inputmsg) > 2:
                print("输入的不是一个两位数，将会取最后两位")
                inputmsg = inputmsg[-2:]
            if charinstr(inputmsg.upper(),"1234567890ABCDEF") == True:
                updateoption(options,"add","defaultcolor",inputmsg)
                defaultcolor = inputmsg
                print("设置成功！")
                break
            else:
                print("输入的字符不正确，将会重新输入......")
        print("将会在3秒后重新读取......")
        time.sleep(3.0)
        continue # 跳出整个大循环再来一次 
    else:
        pass

    # 启动adb服务
    loadpercentui(100,"启动ADB服务",1,1)
    output = runcommand("adb start-server","UTF-8",False)
    if output.find("* daemon started successfully") == -1 and not output == "":
        writelog(script_filename,script_PID,2,"adb服务可能没有正常启动......")
        print("adb服务可能没有正常启动......（按任意键继续）")
        pause(False)


    # 读取完成
    loadpercentui(100,"启动完毕",1,1)
    print("完成！")
    writelog(script_filename,script_PID,1,"启动完成！")
    print("-----------------启动速度-----------------")
    print("启动花费时间：%s秒"%(round(boottotaltime,5)))
    print("读取%s的速度：%s条/秒"%(options_file_name,round(readoptionspeed,4)))
    if preloadtips == True : print("读取tips_in_script.txt的速度：%s条/秒"%(round(readtipspeed,4)))
    if checkfiles == True : print("校验文件的速度：%s条/秒"%(round(checkfilespeed,4)))
    writelog(script_filename,script_PID,1,"读取%s的速度：%s条/秒"%(options_file_name,round(readoptionspeed,4)))
    if preloadtips == True: writelog(script_filename,script_PID,1,"读取tips_in_script.txt的速度：%s条/秒"%(round(readtipspeed,4)))
    if checkfiles ==  True: writelog(script_filename,script_PID,1,"校验文件的速度：%s条/秒"%(round(checkfilespeed,4)))
    if preloadtips == True: 
        readfileavgspeed = (readoptionspeed + readtipspeed) / 2
    else:
        readfileavgspeed = readoptionspeed

    if readfileavgspeed >=200:
        print("这速度是真的离谱")
        writelog(script_filename,script_PID,1,"这速度高的离谱的有点过分")
    elif readfileavgspeed >= 100 and readfileavgspeed <200:
        print("这速度已经非常快了")
        writelog(script_filename,script_PID,1,"这速度非常非常高了")
    elif readfileavgspeed >= 50 and readfileavgspeed <100:
        print("这速度已经很快了")
        writelog(script_filename,script_PID,1,"这速度已经算很高很高的了")
    elif readfileavgspeed >= 20 and readfileavgspeed <50:
        print("这速度已经相当快了")
        writelog(script_filename,script_PID,1,"这速度是相当的高")
    elif readfileavgspeed >= 10 and readfileavgspeed <20:
        print("这速度算比较快的")
        writelog(script_filename,script_PID,1,"这速度算快的了")
    elif readfileavgspeed >= 5 and readfileavgspeed <10:
        print("这速度算正常")
        writelog(script_filename,script_PID,1,"这速度算中等偏上的")
    elif readfileavgspeed >= 3 and readfileavgspeed <5:
        print("这速度有一些慢")
        writelog(script_filename,script_PID,1,"这速度和我家电脑差不多，应该算慢的")
    elif readfileavgspeed >= 2 and readfileavgspeed <3:
        print("这速度相当慢了")
        writelog(script_filename,script_PID,1,"这速度是相当慢")
    elif readfileavgspeed >= 1 and readfileavgspeed <2:
        print("这速度非常慢了")    
        writelog(script_filename,script_PID,1,"这速度非常慢了")
    elif readfileavgspeed <1:
        print("这速度还不是一般的慢")
        writelog(script_filename,script_PID,1,"这速度慢得离谱")
    print("------------------------------------------")
    if not readfiletovariable("%s\\turn_off_logging_tip.txt"%data_setting_path) == "never_show":  # 如果这里面是never_show就不再展示了
        if readfileavgspeed <= 5 and logging == True:
            writelog(script_filename,script_PID,1,"这启动速度有点慢，将会询问用户是否调整日志设置")
            print("当前的启动速度有些慢，是否需要关闭日志或者降低日志等级来提升速度？\n(输入off关闭，level更改记录等级，ignore忽略且不再显示，其他取消)")
            inputmsg = "null"
            inputmsg = str(input("你的选项："))
            if inputmsg.upper() == "OFF":
                writelog(script_filename,script_PID,1,"用户意在关闭日志记录，将会关闭日志记录......")
                updateoption(options,"add","logging",False,options_file_name)
                logging = False
                print("已经成功关闭日志记录，在功能7-11-3可以重新打开！")
            elif inputmsg.upper() == "LEVEL":
                while True:
                    showmsgbox("更改loglevel","更改这个选项可以适当平衡日志记录和运行速度。")
                    print("想要将日志记录等级更新为什么？（当前的loglevel:%d）"%loglevel)
                    # 飞出天际的文本描述 ->
                    print("""loglevel大于等于3：超级详细的日志记录，记录到超级调试\nloglevel大于等于2：详细，记录到详细调试\nloglevel大于等于1：相对于详细，记录到调试\nloglevel等于0：正常，记录到信息\nloglevel等于-1：只显示警告和更高级错误\nloglevel等于-2：只显示错误和更高级错误\nloglevel等于-3：只显示致命错误，最快，但出错就基本没救了\nloglevel为更小：算了，直接不记录了""")
                    inputmsg = "null"
                    inputmsg = str(input("你的选项："))
                    if inputmsg.isnumeric() == True:
                        loglevel = int(inputmsg)
                        writetextintofile("%s\\logging\\logging_level.txt"%data_setting_path,inputmsg)
                        print("更改完成！")
                        break
                    else:
                        print("你没有给定一个正经的数字......按任意键重试")
                        pause(showtext=False)
            elif inputmsg.upper() == "IGNORE":
                print("将不再显示此提示，在功能7-11中可以更改这些设置选项！")
                writetextintofile("%s\\turn_off_logging_tip.txt"%data_setting_path,"never_show")
            else:
                print("你没有输入正确的文本......将会跳过这一步，下一次启动如果仍然缓慢的话将会提示你")
            
    if startedtimes == 10.0:        # 第10次启动时
       writelog(script_filename,script_PID,1,"这是工具箱第十次启动了，记录一下")
       print("这是你第十次启动了，有什么问题或者发现什么bug都可以跟我说哦（按任意键继续）")
       pause(showtext=False)
    if startedtimes == 50.0:
       writelog(script_filename,script_PID,1,"这是工具箱第五十次启动了，记录一下")
       print("这是你第五十次启动了，看来也算是个忠实的用户了（按任意键继续）")
       pause(showtext=False)
    if startedtimes == 100.0:
       writelog(script_filename,script_PID,1,"这是工具箱第一百次启动了，但是真的有人会触发这一条吗")
       print("这是你第一百次启动了，说实话我从来不觉得这个提示能被触发，但是如果你真的触发了......谢谢你的支持（按任意键继续）")
       pause(showtext=False)
    if startedtimes >= 100.0:
        writelog(script_filename,script_PID,1,"这是工具箱大于第100次启动了")
        print("老忠实用户了，对吧")
        
    
    
    localtime = time.localtime()        # 特殊提示
    if (localtime.tm_year,localtime.tm_mon,localtime.tm_mday) == (2024,2,10):   # 这就是2024年2月10号（正式版本里面我设置的2月11号。。。炸了）2
        writelog(script_filename,script_PID,1,"今天是大年初一，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("lunar_new_year")
        a_littel_tip_special = a_little_tip_lunar_new_year_special # 大年初一的特殊提示

    if (localtime.tm_year,localtime.tm_mon,localtime.tm_mday) == (2025,1,29):
        writelog(script_filename,script_PID,1,"今天是大年初一，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("lunar_new_year")
        a_littel_tip_special = a_little_tip_lunar_new_year_special # 大年初一的特殊提示

    if (localtime.tm_year,localtime.tm_mon,localtime.tm_mday) == (2026,2,17):   # 我工具箱应该活不到那个时候
        writelog(script_filename,script_PID,1,"今天是大年初一，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("lunar_new_year")
        a_littel_tip_special = a_little_tip_lunar_new_year_special # 大年初一的特殊提示
        
    if (localtime.tm_mon,localtime.tm_mday) == (1,1):
        writelog(script_filename,script_PID,1,"今天是元旦节，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("new_year")
        a_littel_tip_special = a_little_tip_new_year_special   # 元旦节的特殊提示

    if (localtime.tm_mon,localtime.tm_mday) == (2,24):
        writelog(script_filename,script_PID,1,"今天是元宵节，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("lantern_festival")
        a_littel_tip_special = a_little_tip_lantern_festival_special   # 元宵节的特殊提示
    
    if (localtime.tm_mon,localtime.tm_mday) == (12,25):
        writelog(script_filename,script_PID,1,"今天是圣诞节，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("christmas")
        special_events.append(a_little_tip_christmas_special) # 圣诞节的特殊提示
    
    if (localtime.tm_mon,localtime.tm_mday) == (9,11):
        writelog(script_filename,script_PID,1,"今天是我的生日（我就是啥也不是，在写脚本的这个人），设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = "Justnothing_birthday"
        a_littel_tip_special = a_little_tip_christmas_special # 啥也不是的特殊提示（没错就这个意思）
        
    if (localtime.tm_mon,localtime.tm_mday) == (1,16):
        writelog(script_filename,script_PID,1,"今天是十三怀旧的生日，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("Nonecoldwind_birthday")
        a_littel_tip_special = a_little_tip_christmas_special # 十三怀旧生日的特殊提示

    if (localtime.tm_mon,localtime.tm_mday) == (3,12):
        writelog(script_filename,script_PID,1,"今天是十三怀旧的生日，设置特殊提示......")
        loadedspecialtips = True
        special_events.append("Nonecoldwind_birthday")
        a_littel_tip_special = a_little_tip_christmas_special # 十三怀旧生日的特殊提示
        
    if (localtime.tm_mon,localtime.tm_mday) == (8,18):
        writelog(script_filename,script_PID,1,"今天是SB1.0的生日，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = "SB1.0_birthday"
        a_littel_tip_special = a_little_tip_christmas_special # SB1.0生日的特殊提示
        
    if (localtime.tm_mon,localtime.tm_mday) == (9,11):
        writelog(script_filename,script_PID,1,"今天是我的生日（我就是啥也不是，在写脚本的这个人），设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = "Justnothing_birthday"
        a_littel_tip_special = a_little_tip_christmas_special # 啥也不是的特殊提示（没错就这个意思）
        
    if localtime.tm_hour >= 1 and localtime.tm_hour <= 4:       # 凌晨一点到四点（应该不会有人这时候还醒着吧，反正我不是人）
        writelog(script_filename,script_PID,1,"这么晚了还不睡？已经%d点%d分了，赶紧去睡吧"%(localtime.tm_hour,localtime.tm_min))
        loadedspecialtips = True
        special_events.append("stay_up_late")
        a_littel_tip_special = a_little_tip_lunar_new_year_special # 熬夜的特殊提示

    if (localtime.tm_mon,localtime.tm_mday) == (2,24):  # 后面就不写了，要累死了
        writelog(script_filename,script_PID,1,"今天是元宵节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_lantern_festival_special

    if (localtime.tm_mon,localtime.tm_mday) == (3,12):
        writelog(script_filename,script_PID,1,"今天是植树节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_tree_planting_day_special

    if (localtime.tm_mon,localtime.tm_mday) == (4,4):
        writelog(script_filename,script_PID,1,"今天是清明节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_tomb_sweeping_day_special

    if (localtime.tm_mon,localtime.tm_mday) == (4,1):
        writelog(script_filename,script_PID,1,"今天是愚人节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_fools_day_special

    if (localtime.tm_mon,localtime.tm_mday) == (5,1):
        writelog(script_filename,script_PID,1,"今天是劳动节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_labour_day_special

    if (localtime.tm_mon,localtime.tm_mday) == (5,4):
        writelog(script_filename,script_PID,1,"今天是青年节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_teenager_day_special

    if (localtime.tm_mon,localtime.tm_mday) == (5,12):
        writelog(script_filename,script_PID,1,"今天是母亲节，设置特殊提示......")
        loadedspecialtips = True
        a_little_tip_special_type = ""
        a_littel_tip_special = a_little_tip_mothers_day_special


    # 后面的以后再补上吧
    
        
    
    # 如果是第一次启动就进入引导
    
    if startedtimes == 1.0:
        writelog(script_filename,script_PID,1,"首次启动，进入引导......")
        os.system("title 真的啥也不是啊的工具箱-引导")
        pause(showtext=True)
        cls()
        print("-----------------------引导--------------------------")
        print("欢迎来到真的啥也不是啊的工具箱%s！"%(versionname))
        time.sleep(2.0)
        print("-----------------------------------------------------")
        print("本次更新的内容如下：")
        for whats_new_text in readtextinfile("data\\whats_new.txt"):
            if whats_new_text[0:7] == "[pause]":
                writelog(script_filename,script_PID,-1,"暂停......")
                pause(True)
            elif whats_new_text[0:7] == "[sleep:":
                writelog(script_filename,script_PID,-1,"延迟%s秒......"%float(removespaceinfront(whats_new_text)[8:-1]))
                time.sleep(float(removespaceinfront(whats_new_text)[8:-1]))
            else:
                if not whats_new_text.isspace() and not whats_new_text == " ":cecho("%s"%whats_new_text)
                print()
        writelog(script_filename,script_PID,1,"更新文本展示完成！")
        print("那么最近更新的就是这些了，在使用之前，需要先尝试连接设备吗？\n输入yes(不分大小写)将会进入连接教程，其他将会跳过")
        print("输入完之后需要按下回车（Enter）按键才算是输入完，不然我怎么知道你输没输完啊")
        print("如果输入不了可以点一下这个窗口，因为可能是这个窗口不在最上层，输入的东西跑到别的地方去了")
        writelog(script_filename,script_PID,1,"询问用户是否查看连接教程......")
        if choose(["yes","no"]) == 1:
            writelog(script_filename,script_PID,1,"将会进入连接设备教程......")
            writelog(script_filename,script_PID,1,"展示第1页文本......")
            print("""那么将会进入连接设备教程......

首先，想要破解手表，需要一根四点线
可以在各大购物平台上搜索"小天才四点线"找到对应型号的线
但是新版本的几个机型（Z7A,Z9等）的数据触点藏在SIM卡槽里面
所以个别型号需要自四点线，可以在网上搜索教程
如果你已经拥有了四点线，按任意键继续""")
            pause(False)
            print()
            writelog(script_filename,script_PID,1,"展示第2页文本......")
            print("""使用工具箱时，建议把版本降到2022-2023年发布的，效果最好
因为新版本的各种限制，工具箱不能在新版本发挥最大作用
所以在可能的情况下（新手建议在大佬指导下降级）
尽量把版本降低一点（比如Z6癫疯（巅峰）版的2.3.0，1.4.2也行但有些过于古老）
降级文件（小天才超级系统恢复）可以在各种小天才破解群的群文件里找到，
可以在各个平台搜索，说不定能找到
注：如果你是新手要进这些群的话不建议在里面问问题
最好是拿了东西就走，不要在群里当死人（bushi）
按任意键继续""")
            pause(False)
            writelog(script_filename,script_PID,1,"展示第3页文本......")
            print()
            print("""在连接以前，需要在拨号内输入*#0769651#*打开ADB
但是新版本打开adb需要算adb验证码（这个我也不会，别问我了）
所以还是降级比较直接一点
用到电脑破解，需要用四点线把电脑和手表连接起来
提示：Z6癫疯版的四点线连接时线头是朝左边，不是右边
如果需要刷机，务必保持数据线的稳定
在连接好之后，按任意键继续（没连接好也没事）""")
            pause(False)
            writelog(script_filename,script_PID,1,"展示第4页文本......")
            print()
            print("""在使用ADB（Android Debug Bridge的缩写，安卓调试桥）破解前
需要先安装ADB驱动，接下来会自动打开安装界面
等会需要先连接好设备，看到中间那几栏（没有设备连接/设备没打开adb就是空的）有设备以后
按Install就可以安装了
没有时间安装也没关系，引导走完以后在工具箱主界面->设置与其他->拓展包->安装安卓ADB驱动
就可以再次打开安装界面了
安装完以后，回到这个窗口按任意键继续（5秒后打开）""")
            writelog(script_filename,script_PID,1,"延迟5秒......")
            time.sleep(5.0)
            writelog(script_filename,script_PID,1,"启动ADB驱动安装程序......")
            subp.run("start extensions\\ADBDriverInstaller.exe",shell=True)
            pause(False)
            print()
            writelog(script_filename,script_PID,1,"展示第5页文本......")
            print("""如果需要刷机，则需要用到高通的驱动
接下来也同样会打开安装界面，但操作会相对复杂
但是这个不需要设备连接，可以选择先安装这个
在弹出的窗口中，首先点击Next，再点一次Next
接着在协议界面点击左边的I accept...选项，点击Next
最后点击Install，在安装驱动的询问窗口全部点击安装就行了
安装完以后，回到这个窗口按任意键继续（5秒后打开）""")
            writelog(script_filename,script_PID,1,"延迟5秒......")
            time.sleep(5.0)
            writelog(script_filename,script_PID,1,"启动高通驱动安装程序......")
            subp.run("start extensions\\QualcommUSBDriversForWindows.exe",shell=True)
            pause(False)
            print()
            writelog(script_filename,script_PID,1,"展示第6页文本......")
            print("""一切就绪后，可以在工具箱中的功能2-6\n（主界面->连接与检测设备->检测设备连接状态）检测设备连接
那么接下来将会进入工具箱（按任意键继续）""")
            pause(False)
        else:
            writelog(script_filename,script_PID,1,"将会跳过教程......")
            print("那么将会跳过教程")
        writelog(script_filename,script_PID,1,"教程展示完成！")

    print("在3秒后进入主菜单......")
    writelog(script_filename,script_PID,1,"在3秒后进入主菜单......")
    time.sleep(3.0)    
        
    input_error_times = 0
    while True:
        os.system("title 真的啥也不是啊的工具箱-主界面")
        if loadedspecialtips == False:
            display_tip_name = "a_little_tip_main_%d"%random.choice(range(1,numberoftips))
        else:
            display_tip_name = "a_littel_tip_special"
        main_tip_display = "" 
        exec("main_tip_display = %s"%display_tip_name) 
        if input_error_times >= 50: main_tip_display = "其实你已经浪费了相当长的一段时间了"
        localtime = time.localtime()
        inputmsg = loadmainmemu("主界面","欢迎来到真的啥也不是啊的工具箱！",{1: "关于基础的一些知识和准备工作", 2: "连接设备/检测设备是否连接",
        3: "安装第三方应用（CaremeOS1.0以下和其部分版本）", 4: "刷机工具箱（有比较大的风险，不建议初学者使用）", 5: "备份手表上的文件（暂未完工）",
        6: "适用于小棺材手表部分优化和自定义命令（暂未完工）", 7: "工具箱的设置和其他（暂未完工）"}, main_tip_display)
        
        writelog(script_filename,script_PID,1,"用户输入了[%s]"%(inputmsg))
        
        if inputmsg == "0":
            if input_error_times <= 20:
                print("感谢使用！（按任意键退出）")
            else:
                print("但是你看起来真的很无聊（按任意键退出）")
            pause(False)
            exit(0)
        
        elif inputmsg == "1":
            writelog(script_filename,script_PID,1,"转向基础知识板块......")
            while True:
                writelog(script_filename,script_PID,1,"进入了基础知识板块（1）。")
                cls()
                loadfunctionmenu("基础知识","在开始破解以前学习一些基础知识，从某种意义上来说也是一种明智的选择吧\n\
但是再怎么说，我不是神，只是个萌新，难免会有错误的地方，所以这里的文本参考一下就好","想要了解些什么？",{1:"关于连接设备", 2:"关于安装第三方软件",
        3:"关于root", 4:"关于更多来自SB1.0的帮助"})
                inputmsg = input("你的选项：")

                if inputmsg == "0":
                    writelog(script_filename,script_PID,1,"返回上一级......")
                    break

                elif inputmsg == "1":
                    os.system("title 真的啥也不是啊的工具箱-基础知识")
                    writelog(script_filename,script_PID,1,"进入了基础知识板块（1）中的关于连接设备（1）。")
                    writelog(script_filename,script_PID,1,"展示第1页文本......")
                    print(""" ----------------------------关于连接设备------------------------------
如果想用ADB来调试你的手表，最最最基本的事就是先把ADB打开                                              
在特定版本打开拨号，输入*#0769651#*，在出现的页面勾选打开ADB就行                 
如果想把你的设备连接到电脑上，那就会用到一条数据线
关于数据线，可以在网购平台上搜索“小天才四点线”之类的词条，一般都会有
买到对应机型的四点线后，就可以用你的手表连接到电脑上了
但是有的机型（比如Z7A）这一类数据触点只有两个是外露的，其他的在SIM卡槽里面
这时候就需要自制一根四点线了（可以搜索教程）
但是要想把你的设备用四点线成功连接到电脑上，不仅需要手，还需要安装驱动
在破解过程中会用到ADB驱动和9008驱动，可以选择在工具箱里安装（见功能7-12）
成功安装驱动后，把你的手表连接到电脑上，一般电脑就可以识别出来了
右键“此电脑”，点击“管理”，在窗口左上角一栏的下面点击“设备管理器”
展开“通用串行总线控制器”，一般来说里面有显示一个叫做
Qualcomm USB Composite Device 90B8或者
在最外层有一个ADB interface device之类的东西就算成功了
那么到底要怎么样才算真正能连接成功呢
在ADB工具箱里面输入adb devices并按下回车，如果在输出List of devices attached
下面有输出别的，例如43cc9b8 device，就算是连上了
（按任意键查看下一页）
----------------------------页码 1/2----------------------------------""")
                    pause(False)
                    writelog(script_filename,script_PID,1,"展示第2页文本......")
                    print("""再进一步讲，要怎么样才能真正使用ADB呢？
一般来说，在下面输出的那一行会有别的情况，下面会一一列举解决方法
（设备名） offline：设备离线，可以把手表的数据线拔了重插
（设备名） authorizing：设备还正在授权，可以再稍等一会或者拔掉重插
（设备名） unauthorized：设备还没授权，可以试着重启一次手表
其他的情况这里没列举，如果后面的单词不是device就都有问题
可以多拔掉再重新插几次，也许会有用
在adb工具箱中输入adb reboot edl可以重启到9008
只要在给设备重启指令后几秒听到设备插入的音效并且驱动安装成功了那么
只要没有在进行刷机操作的时候突然断开连接就基本不会有问题
祝你好运！
----------------------------页码 2/2----------------------------------""")
                    pause(True)
                    continue

                elif inputmsg == "2":
                    writelog(script_filename,script_PID,1,"进入了基础知识板块（1）中的关于安装第三方（2）。")
                    writelog(script_filename,script_PID,1,"展示第1页文本......")
                    print("""-----------------------------关于安装第三方---------------------------
这里的文案是给没有root的用户看的
首先，我们应该知道什么才是第三方软件
第三方软件并不是小天才开发的，而是其他开发者
适用安卓系统的安装包的文件后缀是apk（不是exe！！！！）
那么如果你现在手上有一个安装包了，就可以开始操作了
在手表上安装安装第三方，首先要了解到一条ADB指令:
adb push <电脑上的路径> <手表上的路径>
注：引号不要输进去
这个指令可以把电脑上的文件用ADB传输到手表里
既然要在手表上安装第三方，就当然要把安装包传输到手表里了
但是小天才肯定不会直接让你用这条指令的，所以我们应该先解开push锁
方法如下：
确定手表不是最新版本（如果是，可以下载降级文件降级）；
将手表连接至电脑后，在adb工具箱中以下命令：
adb shell am start com.qualcomm.qti.qmmi/.framework.MainActivity
输入完按下回车，手表上会出现一个灰色页面，那个是自检软件
按下右下角的重启 按钮，往下划屏幕找到 重启到QMMI （不要点别的，别问我怎么知道的）
勾选后再往下翻，按确定；手表会重启一次回到这个页面；
同样按右下角的 重启按钮，往下划屏幕找到重启至正常模式，勾选后再往下翻，按确定；
重启完后，就可以正常使用adb push指令了
（按任意键查看下一页）
---------------------------页码 1/4-----------------------------------""")
                    pause(False)
                    writelog(script_filename,script_PID,1,"展示第2页文本")
                    print("""解开push锁后我们就应该把APK文件传输进手表里
把要安装的APK文件重命名为数字或字母（不要有汉字）并记下来
用前面学到的adb push指令把它传进手表的内部存储根目录：/sdcard里
这里的指令示例是C盘中的1.apk
adb push C:\\1.apk /sdcard
在输入安装包在电脑上的路径时可以拖载，会自动识别目录
如果输出是这样的（只是示例，数字和名称会变化）：
C:\\1.apk : 1 file pushed, 0 skipped. 1.4 MB/s (1919810 bytes in 1.145s)
就算成功了
如果遇到别的输出，比如以couldn't read from device结尾就是没解push锁
如果已经解过了就可能是版本太高了，可以试着重启或者降级
或者illegal byte sequence或者Is a directory就是要把文件
命名成中文
其他的方法，一样，重启或者降级都可以
总之，如果成功了，就可以进行下一步——安装了
（按任意键查看下一页）
---------------------------页码 2/4-----------------------------------""")
                    pause(False)
                    writelog(script_filename,script_PID,1,"展示第3页文本......")
                    print("""安装的方法有一点点难以理解，但只要愿意学就还是能学会的
第一步：在ADB工具箱里面输入adb shell并回车打开设备终端
一般来说，输出大概是这样的
D:\\编程\\小天才破解\\工具箱\\ADB工具包>adb shell
msm8937_32go_i25:/ $（在root之后也可能是#）
接下来不要断开手表的连接，输入下一行指令:
pm install-create
这条指令的作用是创建一个安装进程
没问题的话输出大概会是这个：
Success: created install session [1194908162]"（友情提示：方括号里的数字会变）
如果输出了一大堆不知道什么东西，就是要降级了
如果没问题的话，记下方括号里的数字就能开始下一步了
再输入一条指令：
pm install-write <方括号里的数字> <随便输的软件包名> <安装包在手表里的路径>
这里的示例承接上一页的指令，输出一般是:
msm8937_32go_i25:/ # pm install-write 1194908162 com.sb /sdcard/1.apk
Success: streamed 1919810 bytes
如果出现的是
Error: failed to write; /sdcard/1.apk (No such file or directory)
之类的就是文件不存在，再重新把安装包塞进手表里一次就行
如果到了这里还没有问题，那就可以进行最后一步了
（按任意键查看下一页）
---------------------------页码 3/4-----------------------------------""")
                    pause(False)
                    writelog(script_filename,script_PID,1,"展示第4页文本......")
                    print("""最后一步，输入指令:
pm install-commit <方括号里面的数字>
如果输出Failure，有两种可能:
1.软件不支持在手表上下载
2.以Flies still open结尾，文件还正在被占用，可以再试一次安装的步骤
那么如果输出Success呢？恭喜你，你成功了
但是现在安装在手表上的软件还不能直接打开，会提示非法安装
要用同样的方法下载一个小天才启动器
可以在网络上搜索，进阶玩家可以修改软件包名为com.xtc.healthcode.gd，就不会有这个提示了
祝你好运！
---------------------------页码 4/4-----------------------------------""")
                    writelog(script_filename,script_PID,1,"完成，将会在按下按键后返回主菜单。")
                    pause(True)
                    continue
                elif inputmsg == "3":
                    writelog(script_filename,script_PID,1,"进入了基础知识板块（1）中的关于root（3）。")
                    writelog(script_filename,script_PID,1,"询问用户是否查看关于救砖的介绍......")
                    print("""关于root......可能需要一定的知识基础，如果没有的话不建议root
root有一定的风险，如果你没听说过变砖和救砖的话，这里就粗略地介绍一下吧
需要再介绍一次吗？（yes为是，其他都为否）""")
                    choosenum = choose(["yes","no"])
                    if choosenum == 1:
                        writelog(script_filename,script_PID,1,"加载关于救砖的介绍......")
                        print("""那么就大概介绍一下吧
---------------------------变砖和救砖---------------------------------
首先，“变砖”讲的简单一点就是无法正常开机（例如黑屏和反复重启）
这种情况下我们是没法正常操作手表的，所以想让手表能正常开机，就需要救砖
救砖一般会用到镊子一类能短接的导体
在手表的sim（为什么我输入法的第一个待选项是司马）卡槽里面有两个金属短接触点
有的型号有很多触点，具体是哪两个可以在网上搜索或者求助
一般使用镊子连接两个短接触点就可以让设备能被识别为9008设备
但有时需要在开机过程中短接才能被识别，所以如果不能识别出来的话可以试着一直按着电源键
这时就需要打开降级用的程序并点击开始按钮，等待开始降级
降级完成后，手表就能正常使用了
救砖后一般会清除所有数据，所以经常刷机的话建议定期备份数据
（按任意键继续）
---------------------------页码 1/1-----------------------------------""")
                        pause(False)
                    else:
                        writelog(script_filename,script_PID,1,"将会跳过......")
                        print("将会跳过这一步......")

                    print("那么不废话了，开始教学")
                    print("但是要注意！")
                    cecho("这个方法只适用于%sZ6巅峰版及以上的机型!!!{%s}(反正我在Z5试了就变成砖头了)"%("{7C}",defaultcolor))
                    print("\n还要继续吗？（yes继续，其他取消）")
                    writelog(script_filename,script_PID,1,"询问用户是否继续（总之我家里已经有4块砖头，高兴）")
                    choosenum = choose(["yes","no"])
                    if choosenum == 1:
                        writelog(script_filename,script_PID,1,"他选择了继续？将会展示关于root的文本")
                        writelog(script_filename,script_PID,1,"展示第1页文本")
                        print("""那么，现在开始教学......
首先，需要下载的文件如下:
高通的刷机工具：QFIL（全称Qualcomm Flash Image Loader）
和高版本的分区文件（后缀为MBN，在firmware文件夹里，可以不下载）
下载后打开QFIL，并在确保驱动已经安装和数据线绝对稳定的情况下开始操作
第一步:提取boot分区
在ADB工具包中输入adb reboot edl，等待手表重启到9008；
在qfil窗口左上角的Select Build Type处勾选Flat Build,
并点击Select Programmer一栏右侧的Browse按钮，
选择分区表文件，点击窗口顶上一栏的Tools，点击Partition Manager；
在弹出的窗口点击ok，稍微等待几秒便会弹出另一个窗口；
在列表里往下翻，找到boot，左键点击他所在的格子（一定要左键点击一次！！！）
接着再右键点击一次，点击manage partition；
点击弹出窗口中的read data，等待读取完成后在status窗口可以看到读取的文件的路径；
找到那个文件（后缀应该是bin），记录下路径后面会要用到
记录下路径后点击close，在上级窗口再点击一次close，手表将会开机；
（按任意键查看下一页）
---------------------------页码 1/4-----------------------------------""")
                        pause(False)
                        writelog(script_filename,script_PID,1,"展示第2页文本......")
                        print("""在手表上安装Magisk（一个root管理器）和MT管理器（一个文件管理器）
将读取到的bin文件传入手表，打开Magisk，点击“安装”；
进入新窗口后点击“下一步”，不要点保留AVB；
点击“选择并修补一个文件”，在接下来的页面点击使用选择完成操作；
选择刚刚传输进手表里的文件；
会进入一个新窗口，等待修补完成（出现Done即可）；
修补完成后，将修补好的img文件（路径在输出框里）传输到电脑上；
将img文件改名为boot.img，方便以后使用；
创建一个文本文档，改名为misc.bin，其中的内容为：
boot-recovery
编码为UTF-8；
将boot.img和misc.bin准备好后，就可以准备开始刷入了
（按任意键查看下一页）
---------------------------页码 2/4-----------------------------------""")
                        pause(False)
                        writelog(script_filename,script_PID,1,"展示第3页文本......")
                        print("""将手表重启到9008；
在qfil窗口左上角的Select Build Type处勾选Flat Build,
并点击Select Programmer一栏右侧的Browse按钮，
选择分区表文件，点击窗口顶上一栏的Tools，点击Partition Manager；
在弹出的窗口点击ok，稍微等待几秒便会弹出另一个窗口；
在列表里往下翻，找到recovery，左键点击他所在的格子；
接着再右键点击一次，点击manage partition；
点击弹出窗口中的load image，选择之前的boot.img，等待刷入完成；
刷入完成后点击close，在原来的列表中找到misc；
左键点击他所在的格子，接着再右键点击一次，点击manage partition；
点击弹出窗口中的load image，选择之前的misc.bin，等待刷入完成；
再点击一次close，在列表中点击close，手表就会重启；
重启完成如果能正常开机，打开Magisk，就可以管理你的root权限了
（按任意键查看下一页）
---------------------------页码 3/4-----------------------------------""")
                        pause(False)
                        writelog(script_filename,script_PID,1,"展示第4页文本......")
                        print("""那么接下来就是常见的问题了
在Magisk里面界面显示不正常?更改分辨率或者DPI就可以了
手表开不了机？超级恢复一次再重新试试
怎么解除root？用页码3同样的方法，把原来的镜像分别刷回去
为什么桌面反复重启？高版本不能改DPI，可以尝试恢复后改分辨率
为什么微聊收不到消息？回复出厂版本后再重新升级可能有用
那么就这些了，祝你好运！
---------------------------页码 4/4-----------------------------------""")
                        writelog(script_filename,script_PID,1,"完成，将会在暂停后返回菜单。")
                        pause(True)
                        continue
                    else:
                        writelog(script_filename,script_PID,1,"已经取消，将会在暂停后返回菜单......")
                        print("那么，按任意键返回菜单......")
                        pause(False)
                        continue

                elif inputmsg == "4":
                    writelog(script_filename,script_PID,1,"进入了基础知识板块（1）中的SB1.0工具箱（4）。")
                    writelog(script_filename,script_PID,1,"询问用户的启动方式.......")
                    print("需要在窗口内执行还是窗口外执行？\n1.窗口内启动\n2.窗口外启动\n注：输入0可以取消/返回上一级")
                    inputmsg = input("你的选项：")
                    writelog(script_filename,script_PID,1,"用户输入了[%s]。"%inputmsg)
                    if inputmsg == "0":
                        continue
                    if inputmsg == "1":
                        writelog(script_filename,script_PID,1,"在窗口内启动......")
                        print("启动中......")
                        if exist("SB1.0-ADB_introduction.bat"):
                            subp.run("SB1.0-ADB_introduction.bat")
                        else:
                            writelog(script_filename,script_PID,1,"工具箱不存在，将无法启动......")
                            print("工具箱不见了......将无法启动")
                        print("命令执行完成！（按任意键返回菜单）")
                        pause(False)
                        continue
                    elif inputmsg == "2":
                        writelog(script_filename,script_PID,1,"在窗口外启动......")
                        print("启动中......")
                        if exist("SB1.0-ADB_introduction.bat"):
                            subp.run("start SB1.0-ADB_introduction.bat",shell=True)
                            print("命令执行完成！（按任意键返回菜单）")
                        else:
                            writelog(script_filename,script_PID,1,"工具箱不存在，将无法启动......")
                            print("工具箱不见了......将会无法启动（按任意键返回菜单）")
                        pause(False)
                        continue
                    else:
                        print("你貌似输错了......按任意键返回菜单")
                        pause(False)
                        continue

                else:
                    print("你貌似输错了......按任意键返回菜单")
                    pause(False)
                    continue

        elif inputmsg == "2":
            writelog(script_filename,script_PID,1,"转向连接设备......")
            while True:
                writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）。")
                cls()
                loadfunctionmenu("连接设备","第一步，也是最最最最基本的一步，就是连接设备了","想干些什么？",{1:"进行有线连接", 
            2:"进行无线连接", 3:"选择要操作的设备（如有多个设备连接）", 4:"查看当前连接的设备的在局域网中的ip地址", 
            5:"有线转无线连接（电脑和手表在同一局域网）", 6:"断开所有连接", 7:"检测设备连接状态", 8:"查看被连接设备的状态"})
                inputmsg = input("你的选项：")
                if inputmsg == "0":
                    writelog(script_filename,script_PID,1,"返回上一级......")
                    break


                elif inputmsg == "1":
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的进行有线连接（1）。")
                    writelog(script_filename,script_PID,1,"按任意键后开始连接......")
                    if not adb_desired_device_sn == "":
                        adb_desired_device_sn = ""
                        writelog(script_filename,script_PID,1,"设备聚焦已取消。")
                        print("已经取消了当前聚焦的设备！")
                    print("请将手表连接电脑，然后按任意键继续")
                    pause(False)
                    print("\n重启adb服务......")
                    writelog(script_filename,script_PID,1,"开始重启adb服务。")
                    writelog(script_filename,script_PID,1,"关闭adb服务......")
                    output = runcommand("adb kill-server","UTF-8")
                    if not output == "":
                        writelog(script_filename,script_PID,2,"检查到了异常的输出，最好不要有事情（这才刚开始啊喂）")
                        print("貌似出错了......不过可能是因为首次启动adb服务，没关系的，将会继续")
                    writelog(script_filename,script_PID,1,"开启adb服务......")
                    output = runcommand("adb start-server","UTF-8")
                    if output.find("* daemon started successfully") == -1:
                        writelog(script_filename,script_PID,2,"没有检查到正常的输出，不知道会不会出问题，将会在按任意键后继续")
                        print("这次可能真的有问题了，没有发现进程启动成功的信息")
                        print("将会在按任意键后继续操作，说不定只是因为特殊原因")
                        pause(False)
                    print("\n断开所有连接......")
                    writelog(script_filename,script_PID,1,"断开所有连接......")
                    output = runcommand("adb disconnect","UTF-8")
                    if output.find("disconnected everything") == -1:
                        writelog(script_filename,script_PID,2,"断开连接的操作没有成功，可能出现了未知问题......炸了")
                        print("断开连接的操作没有成功，可能出现了未知问题")
                        pause(False)
                    print("\n检测当前连接......")
                    writelog(script_filename,script_PID,1,"检测当前连接......")
                    output = runcommand("adb devices -l","UTF-8",False)
                    output = output.splitlines()
                    print("\n当前连接的设备：")
                    if len(output) > 1:
                        writelog(script_filename,script_PID,1,"当前的设备列表：")
                        for devicenum in range(1,len(output)):
                            writelog(script_filename,script_PID,1,"[%d] %s"%(devicenum,output[devicenum]))
                            print("[%d] %s"%(devicenum,output[devicenum]))
                        if len(output) > 2:
                            writelog(script_filename,script_PID,1,"设备多于一个，将会提示用户。")
                            print("当前有多个设备，建议同时只连接一个设备，或者在选择设备一栏中选择要操作的设备\n")
                    else:
                        print("（暂无）\n")
                        writelog(script_filename,script_PID,1,"当前暂未连接设备。")
                    writelog(script_filename,script_PID,1,"全部完成，暂停。")
                    pause()
                    writelog(script_filename,script_PID,1,"返回上一级......")
                    continue

                
                elif inputmsg == "2":
                    os.system("title 真的啥也不是啊的工具箱-连接设备")
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的进行无线连接（2）。")
                    if not adb_desired_device_sn == "":
                        adb_desired_device_sn = ""
                        writelog(script_filename,script_PID,1,"设备聚焦已取消。")
                        print("已经取消了当前聚焦的设备！")
                    writelog(script_filename,script_PID,1,"读取上一次使用的adb的ip......")
                    if not exist("%s\\lastest_wireless_connection_ip.txt"%data_setting_path):
                        writetextintofile("%s\\lastest_wireless_connection_ip.txt"%data_setting_path,"unknown")
                    lastest_adb_connection_ip = readfiletovariable("%s\\lastest_wireless_connection_ip.txt"%data_setting_path)
                    writelog(script_filename,script_PID,1,"读取的内容：[%s]"%lastest_adb_connection_ip)
                    if lastest_adb_connection_ip == "unknown" or not isipv4address(lastest_adb_connection_ip):
                        if lastest_adb_connection_ip == "unknown":writelog(script_filename,script_PID,1,
                            "这貌似是第一次使用这个功能，没有读取到上一次的ip")
                        elif not isipv4address(lastest_adb_connection_ip):writelog(script_filename,script_PID,1,
                            "上一次输入的ip不正确，将会忽略")
                        print("请输入手表无线adb开启的ip和端口（如127.0.0.1:5555）")
                        print("注意：冒号必须是英文的")
                        print("（不想要输入了就输入0返回上一级，不论在哪里都一样）")
                        current_adb_connection_ip = "127.0.0.1:5555"
                        while True:
                            current_adb_connection_ip = input("你的选项：")
                            writelog(script_filename,script_PID,1,"用户输入了[%s]。"%(current_adb_connection_ip))
                            if current_adb_connection_ip == "":
                                writelog(script_filename,script_PID,1,"用户没有输入，将会重新调起输入......")
                                print("你没有输入......将会重新请求输入")
                            elif current_adb_connection_ip == "0":
                                writelog(script_filename,script_PID,1,"将会返回上一级......")
                                break
                            elif not isipv4address(current_adb_connection_ip):
                                writelog(script_filename,script_PID,1,"用户的输入不正确，将会重新调起输入......")
                                print("""你输入的地址不正确......一个正常的地址应当包含以下要求:
地址（冒号前面的）：用"."分割四个数字，每一个都是在0-255之间的数字;
端口（冒号后面的）：一个从0-65535的数字。
随便输入是没用的，需要在打开无线调试之后查看地址和端口（可以用连接设备的功能4，5，6来了解更多）
将会请求重新输入......\n""")
                            else:
                                break
                    else:
                        print("上一次输入的ip地址和端口：[%s]"%lastest_adb_connection_ip)
                        print("如果要连接到这个端口的话这里留空（直接按回车不输入任何东西）")
                        print("如果要换一个地址的话直接在这里输入就好,退出的话输入0")
                        current_adb_connection_ip = "127.0.0.1:5555"
                        while True:
                            current_adb_connection_ip = input("你的选项：")
                            print()
                            writelog(script_filename,script_PID,1,"用户输入了[%s]。"%(current_adb_connection_ip))
                            if current_adb_connection_ip == "":
                                writelog(script_filename,script_PID,1,"用户没有输入，将会将本次ip设为上一次的ip......")
                                current_adb_connection_ip = lastest_adb_connection_ip
                                break
                            elif current_adb_connection_ip == "0":
                                writelog(script_filename,script_PID,1,"将会返回上一级......")
                                break
                            elif not isipv4address(current_adb_connection_ip):
                                writelog(script_filename,script_PID,1,"用户的输入不正确，将会重新调起输入......")
                                print("""你输入的地址不正确......一个正常的地址应当包含以下要求:
地址（冒号前面的）：用"."分割四个数字，每一个都是在0-255之间的数字;
端口（冒号后面的）：一个从0-65535的数字。
随便输入是没用的，需要在打开无线调试之后查看地址和端口（可以用连接设备的功能4，5，6来了解更多）
将会请求重新输入......\n""")
                            else:
                                break

                    if current_adb_connection_ip == "0":
                        continue
                    writetextintofile("%s\\lastest_wireless_connection_ip.txt"%data_setting_path,current_adb_connection_ip)
                    writelog(script_filename,script_PID,1,"开始连接到%s......"%current_adb_connection_ip)
                    print("连接到%s......"%current_adb_connection_ip)
                    output = runcommand("adb connect %s"%(current_adb_connection_ip))
                    if not output.find("failed to authenticate") == -1:
                        writelog(script_filename,script_PID,1,"应该是授权失败了，再连接一次应该就行了")
                        print("认证失败了，在连接一次或许会有用？")

                    elif not output.find("already connected to") == -1:
                        writelog(script_filename,script_PID,1,"应该是已经连接好了")
                        print("已经连接到这个设备了，快去试试吧！")

                    elif not output.find("connected to") == -1:
                        writelog(script_filename,script_PID,1,"连接成功！")
                        print("连接成功！")
                    else:
                        writelog(script_filename,script_PID,1,"连接失败.....是不是输错了？")
                        print("连接失败......")
                    print("（按任意键返回上一级）")
                    pause(showtext=False)
                    continue
   

                elif inputmsg == "3":
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的选择设备（3）。")
                    print("\n检测当前连接......")
                    writelog(script_filename,script_PID,1,"检测当前连接......")
                    output = runcommand("adb devices","UTF-8",False,False)
                    output = output.splitlines()
                    print("\n当前连接的设备：")
                    if len(output) == 2:
                        writelog(script_filename,script_PID,1,"只有一个ADB设备，不需要操作")
                        print("当前只连接了一个设备，其实不需要选择设备的......")
                        writelog(script_filename,script_PID,1,"当前的ADB设备：%s"%output[1])
                        print("当前连接的设备：%s"%output[1])

                    elif len(output) > 2:
                        devlist_dict = {}
                        writelog(script_filename,script_PID,1,"设备多于一个，将会进入选择界面。")
                        print("检测到了多个设备连接，下面是列表：")
                        writelog(script_filename,script_PID,1,"当前连接的设备列表：")
                        for devicenum in range(1,len(output)):
                            writelog(script_filename,script_PID,1,"%d.%s"%(devicenum,output[devicenum]))
                            print("%d.%s"%(devicenum,output[devicenum]))
                            device_sn = output[devicenum].split()
                            exec('choose_num_%s = output[devicenum]'%devicenum)
                            devlist_dict["choose_num_%s"%(devicenum)] = output[devicenum]
                        print("reset.重置选择的设备（就是取消当前聚焦的设备）")
                        if not (adb_desired_device_sn == "" or adb_desired_device_sn.isspace()):
                            print("当前选择的设备：%s"%adb_desired_device_sn.split(" ")[1])
                        print("\n那么你想要操作的是哪一个设备？（输入代码就行）")
                        writelog(script_filename,script_PID,1,"请求用户选择设备代号......")
                        choose_device_num = input("你的选项：")
                        if not choose_device_num.isdigit():
                            if choose_device_num.upper() == "RESET":
                                print("正在重置......")
                                adb_desired_device_sn = ""
                                print("设置完成！")
                            elif choose_device_num == "":
                                writelog(script_filename,script_PID,1,"他留空了，将会跳过")
                                print("你输入的内容不正确......将会跳过")
                            else:
                                writelog(script_filename,script_PID,1,"他怎么输入了不是数字的东西。。。将会跳过")
                                print("你输入的内容不正确......将会跳过")
                        else:
                            choosed_device_desc = ""
                            if "choose_num_%s"%(choose_device_num) in devlist_dict.keys(): # 判断变量有没有被定义
                                choosed_device_sn = devlist_dict["choose_num_%s"%(choose_device_num)]
                                choosed_device_sn = str(choosed_device_sn).split("\t")[0]
                                writelog(script_filename,script_PID,1,"选择的设备：%s"%choosed_device_sn)
                                print("选择的设备：%s"%choosed_device_sn)
                                adb_desired_device_sn = "-s %s"%choosed_device_sn
                                print("设置完成！")
                            else:
                                writelog(script_filename,script_PID,1,"他输入的设备代号不存在，将会跳过")
                                print("当前输入的设备代号不存在......")
                    else:
                        print("（暂无）\n")
                        writelog(script_filename,script_PID,1,"当前暂未连接设备......那他来这里干嘛？")
                        print("\n当前暂无设备连接......等有设备之后再来吧？")
                    pause()

                elif inputmsg == "4":
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的查看ip地址（4）。")
                    writelog(script_filename,script_PID,1,"等待设备连接......")
                    waitforadbdevice(True)
                    print("详细输出：")
                    print("---------------------------------")
                    output = runcommand("adb shell ifconfig wlan0")
                    print("---------------------------------")
                    if len(output.splitlines()) <= 6:
                        writelog(script_filename,script_PID,1,"当前设备貌似没有连接到局域网......将在按任意键后返回上一级")
                        print("当前设备貌似没有连接到局域网......（按任意键返回菜单）")
                    else:
                        deviceip = "null"
                        if not output.find("inet addr") == -1:
                            deviceip = str(output[output.find("inet addr:")+len("inet addr:"):]).split(" ")[0] # 从inet addr:开始到出现空格的字符
                        if isipv4address(deviceip):
                            writelog(script_filename,script_PID,1,"读取成功，ip为[%s]。将在按任意键后返回上一级......"%deviceip)
                            print("当前设备在局域网的ip：[%s]"%deviceip)
                            print("完成！（按任意键返回菜单）")
                        else:
                            writelog(script_filename,script_PID,1,"读取失败......将在按任意键后返回上一级")
                            print("读取失败......试着自己找一项叫做inet addr的项目？（按任意键返回菜单）")
                    pause(False)
                    continue

                elif inputmsg == "5":
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的有线转无线连接（5）。")
                    print("这个东西不一定会成功，有些版本不允许使用tcpip指令（看运气吧）")
                    print("获取当前设备在局域网中的ip......")
                    writelog(script_filename,script_PID,1,"读取设备ip......")
                    waitforadbdevice(True)
                    print("---------------------------------")
                    output = runcommand("adb shell ifconfig wlan0")
                    print("---------------------------------")
                    if len(output.splitlines()) <= 6:
                        print("当前设备貌似没有连接到局域网......（按任意键返回菜单）")
                        pause(False)
                        continue
                    else:
                        deviceip = "null"
                        if not output.find("inet addr") == -1:
                            deviceip = str(output[output.find("inet addr:")+len("inet addr:"):]).split(" ")[0] # 从inet addr:开始到出现空格的字符
                        if isipv4address(deviceip):
                            writelog(script_filename,script_PID,1,"ip读取成功，为[%s]。"%(deviceip))
                            print("当前设备在局域网的ip：[%s]"%deviceip)
                            print("完成！")
                        else:
                            writelog(script_filename,script_PID,2,"ip读取失败......")
                            print("读取失败......试着自己手动连接？（也可能没有连接到局域网，按任意键返回菜单）")
                            pause(False)
                            continue
                    writelog(script_filename,script_PID,1,"重启adb到端口%d......"%(adb_port))
                    print("\n让设备在端口%d监听TCP/IP连接......（说的这么高级就是adb tcpip %d）"%(adb_port,adb_port))
                    if str(adb_port).isdigit():
                        if int(adb_port) >= 0 and int(adb_port) <= 65535:
                            pass
                        else:
                            fatalerror("script -> main -> connect/check_connection","连接/检查连接设备：\n\t端口怎么超出范围了......你是不是乱动文件了？\n\t\
如果你知道怎么改，记得把它改回0-65535的数字（建议是5555）\n\t获取到的端口:%d"%adb_port)
                    else:
                        fatalerror("script -> main -> connect/check_connection","连接/检查连接设备：\n\t端口怎么不是一个数字......你是不是乱动文件了？\n\t\
如果你知道怎么改，记得把它改回0-65535的数字（建议是5555）\n\t获取到的端口:%d"%adb_port)
                    output = runcommand("adb tcpip 5555")
                    if not output.upper().find("USER-VERSION") == -1:
                        writelog(script_filename,script_PID,1,"当前版本用不了tcpip指令，连接失败......")
                        print("当前版本貌似用不了tcpip指令......（按任意键返回菜单）")
                        pause(False)
                        continue
                    else:
                        pass
                    writelog(script_filename,script_PID,1,"连接到%s:%d......"%(deviceip,adb_port))
                    print("\n连接到%s:%d......"%(deviceip,adb_port))
                    output = runcommand("adb connect %s:%d"%(deviceip,adb_port))
                    if not output.find("failed to authenticate") == -1:
                        writelog(script_filename,script_PID,1,"应该是授权失败了，再连接一次应该就行了")
                        print("\n认证失败了，再连接一次或许会有用？")

                    elif not output.find("already connected to") == -1:
                        writelog(script_filename,script_PID,1,"应该是已经连接好了")
                        print("\n已经连接到这个设备了......")

                    elif not output.find("connected to") == -1:
                        writelog(script_filename,script_PID,1,"连接成功！")
                        print("\n连接成功！")
                    else:
                        writelog(script_filename,script_PID,1,"连接失败.....出错了？")
                        print("\n连接失败......看看输出说不定能找到问题？")
                    writelog(script_filename,script_PID,1,"将在按任意键后返回菜单......")
                    print("（按任意键返回上一级）")
                    pause(showtext=False)


                elif inputmsg == "6":
                    if not adb_desired_device_sn == "":
                        adb_desired_device_sn = ""
                        writelog(script_filename,script_PID,1,"设备聚焦已取消。")
                        print("已经取消了当前聚焦的设备！")
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的断开所有连接（6）。")
                    writelog(script_filename,script_PID,1,"断开所有连接......")
                    print("断开所有连接......")
                    output = runcommand("adb disconnect")
                    if output.find("disconnected everything") == -1:
                        print("不知道是不是出错了，没有看到正确的输出")
                        writelog(script_filename,script_PID,2,"断开连接貌似失败了......")
                    else:
                        print("完成！（按任意键返回菜单）")
                    writelog(script_filename,script_PID,1,"将在按任意键后返回菜单......")
                    pause(False)

                elif inputmsg == "7":
                    exist_offlined_device = False
                    exist_unauthorized_device = False
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的检测当前连接（7）。")
                    writelog(script_filename,script_PID,1,"在2秒后检测ADB设备......")
                    if not adb_desired_device_sn == "":
                        showmsgbox("检测设备","已经取消当前聚焦的设备！\n将在2秒后检测设备......")
                        adb_desired_device_sn = ""
                        writelog(script_filename,script_PID,1,"设备聚焦已取消。")
                    else:
                        showmsgbox("检测设备","将在2秒后检测设备......")
                    time.sleep(2.0)
                    print("\n检测ADB设备连接......")
                    output = subp.getoutput("adb %s devices"%adb_desired_device_sn)
                    print("当前连接的设备：\n")
                    output = output.splitlines()
                    if len(output) > 1:
                        for device in range(1,len(output)):
                            device = output[device]
                            print("%s  ->   "%device.split("\t")[0],end="")
                            if not str(device).split("\t")[1].find("offline") == -1:
                                print("已离线")
                                writelog(script_filename,script_PID,1,"检测到设备%s，状态：离线"%device.split("\t")[0])
                                exist_offlined_device = True 
                            elif not str(device).split("\t")[1].find("unauthorized") == -1:
                                print("未授权")
                                writelog(script_filename,script_PID,1,"检测到设备%s，状态：未授权"%device.split("\t")[0])
                                exist_unauthorized_device = True
                            elif not str(device).split("\t")[1].find("device") == -1:
                                writelog(script_filename,script_PID,1,"检测到设备%s，状态：已连接"%device.split("\t")[0])
                                print("已连接")
                    else:
                        print("（暂无设备）")
                        writelog(script_filename,script_PID,1,"暂未检测到设备......")
                        print("\n可能是驱动没安装好，手表adb没打开或者数据线没接好")
                    if exist_offlined_device:
                        writelog(script_filename,script_PID,1,"有离线的设备，将会提示用户......")
                        print("\n检测到了离线的设备，可以试着把设备拔了重新连接一下")
                    if exist_unauthorized_device:
                        writelog(script_filename,script_PID,1,"有未授权的设备，将会提示用户......")
                        print("\n检测到了未授权的设备，可以试着设备重启一下")
                    if (not exist_offlined_device) and (not exist_unauthorized_device) and len(output) > 1:
                        writelog(script_filename,script_PID,1,"连接正常！")
                        print("\n 一切正常！")
                    del exist_offlined_device,exist_unauthorized_device
                    pause(True)
                    print("--------------------------------")
                    writelog(script_filename,script_PID,1,"检测高通设备连接......")
                    print("检测高通的设备连接......")
                    output = runcommand("lsusb",showoutput=False)
                    print("当前连接的设备：\n")
                    if output == "":
                        writelog(script_filename,script_PID,1,"暂未检测到设备")
                        print("（暂无设备）")
                        print("\n可能是驱动没安装好或者数据线没接好")
                    else:
                        writelog(script_filename,script_PID,1,"检测到的设备：%s"%output)
                        print(output)
                        if not output.find("9008") == -1:
                            print("\n检测到了在9008（刷机模式）的设备，应该是没问题了")
                            writelog(script_filename,script_PID,1,"检测到在9008的设备")
                        if not output.find("90B8") == -1:
                            writelog(script_filename,script_PID,1,"检测到在90B8的设备")
                            print("\n检测到了在90B8（正常模式）的设备，应该是没问题了")
                        if not output.find("900E") == -1:
                            writelog(script_filename,script_PID,1,"检测了砖头（900E）设备")
                            print("\n检测到了在900E（砖头模式）的设备，驱动没问题了，恭喜你有了一个砖头（开个玩笑，赶紧去救砖吧）")
                    writelog(script_filename,script_PID,1,"将在按任意键后返回菜单......")
                    pause(True)
                    continue

                elif inputmsg == "8":
                    writelog(script_filename,script_PID,1,"进入了连接与检测设备板块（2）中的查看设备信息（8）。")
                    writelog(script_filename,script_PID,1,"获取设备基本信息......")
                    print("获取设备信息......")
                    waitforadbdevice(True,False)
                    device_model = runcommand("adb shell getprop ro.product.model","UTF-8",False)
                    device_brand = runcommand("adb shell getprop ro.product.brand","UTF-8",False)
                    device_system_version = runcommand("adb shell getprop ro.product.current.softversion","UTF-8",False)
                    device_android_version = runcommand("adb shell getprop ro.build.version.release","UTF-8",False)
                    device_android_sdk = runcommand("adb shell getprop ro.build.version.sdk","UTF-8",False)
                    writelog(script_filename,script_PID,1,"当前获取的设备基本信息：设备型号：[%s],设备厂商：[%s],系统版本：[%s],安卓版本：[%s],安卓SDK：[%s]"%\
                             (device_model,device_brand,device_system_version,device_android_version,device_android_sdk))
                    print("\n当前连接设备的信息：")
                    print("--------------基本信息------------")
                    print("设备型号：%s"%device_model)
                    print("设备厂商：%s"%device_brand)
                    print("系统版本：%s"%device_system_version,end="")
                    if device_system_version == "11.45.14":
                        writelog(script_filename,script_PID,1,"版本号不错，和我的一样（bushi")
                        print("  这就是我的手表系统版本（我改的就是这个）")
                    else:
                        print()
                    print("Android版本：%s（SDK为%s）"%(device_android_version,device_android_sdk))
                    pause(True)
                    
                    print("--------------CPU信息------------")
                    writelog(script_filename,script_PID,1,"获取CPU信息......")
                    output = runcommand("adb shell cat /proc/cpuinfo","UTF-8",False)
                    if not output.find("Hardware\t: ") == -1:
                        device_cpu_name = output[output.find("Hardware\t: "):].split("\n")[0].split(":")[1]
                        print("CPU名称/厂商：%s"%device_cpu_name)
                    else:
                        print("CPU名称/厂商：%s"%"我不到啊")
                    device_cpu_processor_num = str(output).count("processor\t")
                    device_cpu_abi_list = runcommand("adb shell getprop ro.product.cpu.abilist","UTF-8",False)
                    device_cpu_usage = str(runcommand("adb shell dumpsys cpuinfo","UTF-8",False).splitlines()[-1]).split(" ")[0]
                    print("CPU核心数：%s"%device_cpu_processor_num)
                    print("CPU使用量：%s"%device_cpu_usage)
                    print("CPU支持的ABI：%s"%device_cpu_abi_list)
                    pause(True)
                    writelog(script_filename,script_PID,1,"当前获取的信息：CPU名称/厂商：[%s],CPU核心数：[%s],CPU使用量：[%s],CPU支持的ABI：[%s]"%\
                             (device_cpu_name, device_cpu_processor_num,device_cpu_abi_list,device_cpu_usage))
                    print("-----------------------内存信息---------------------")
                    writelog(script_filename,script_PID,1,"获取内存信息......")
                    output = runcommand("adb shell cat /proc/meminfo","UTF-8",False)
                    device_mem_total_KB = output[output.find("MemTotal:"):].split("\n")[0].split(" ")[-2]         # 总共的运存
                    device_mem_available_KB = output[output.find("MemAvailable:"):].split("\n")[0].split(" ")[-2] # 可用的运存
                    # device_mem_used_KB = device_mem_total_KB - device_mem_available_KB                          # 已用的运存（在后面）

                    device_swap_total_KB = output[output.find("SwapTotal:"):].split("\n")[0].split(" ")[-2]       # 同理，这是交换空间
                    device_swap_available_KB = output[output.find("SwapFree:"):].split("\n")[0].split(" ")[-2]

                    output = runcommand("adb shell df /","UTF-8",False)                                           # 这是根目录
                    output_split = output.splitlines()[1].split(" ")
                    device_rootdir_total_KB = removecharinlist(output_split)[1]
                    device_rootdir_used_KB = removecharinlist(output_split)[2]
                    device_rootdir_available_KB = removecharinlist(output_split)[3]

                    output = runcommand("adb shell df /sdcard","UTF-8",False)                                     # 这是sdcard
                    output_split = output.splitlines()[1].split(" ")
                    device_sdcard_total_KB = removecharinlist(output_split)[1]
                    device_sdcard_used_KB = removecharinlist(output_split)[2]
                    device_sdcard_available_KB = removecharinlist(output_split)[3]

                    if device_mem_available_KB.isdigit():
                        device_mem_available_KB = int(device_mem_available_KB)
                    else:
                        device_mem_available_KB = -1

                    if device_mem_total_KB.isdigit():
                        device_mem_total_KB = int(device_mem_total_KB)
                    else:
                        device_mem_total_KB = -1

                    if device_swap_total_KB.isdigit():
                        device_swap_total_KB = int(device_swap_total_KB)
                    else:
                        device_swap_total_KB = -1

                    if device_swap_available_KB.isdigit():
                        device_swap_available_KB = int(device_swap_available_KB)
                    else:
                        device_swap_available_KB = -1

                    if str(device_rootdir_total_KB).isdigit():
                        device_rootdir_total_KB = int(device_rootdir_total_KB)
                    else:
                        device_rootdir_total_KB = -1

                    if str(device_rootdir_available_KB).isdigit():
                        device_rootdir_available_KB = int(device_rootdir_available_KB)
                    else:
                        device_rootdir_available_KB = -1

                    if str(device_rootdir_used_KB).isdigit():
                        device_rootdir_used_KB = int(device_rootdir_used_KB)
                    else:
                        device_rootdir_used_KB = -1

                    if str(device_sdcard_used_KB).isdigit():
                        device_sdcard_used_KB = int(device_sdcard_used_KB)
                    else:
                        device_sdcard_used_KB = -1

                    if str(device_sdcard_total_KB).isdigit():
                        device_sdcard_total_KB = int(device_sdcard_total_KB)
                    else:
                        device_sdcard_total_KB = -1

                    if str(device_sdcard_available_KB).isdigit():
                        device_sdcard_available_KB = int(device_sdcard_available_KB)
                    else:
                        device_sdcard_available_KB = -1

                    device_swap_used_KB = device_swap_total_KB - device_swap_available_KB   # 计算已用
                    device_mem_used_KB = device_mem_total_KB - device_mem_available_KB

                    device_mem_available_percent = 100 * device_mem_available_KB / device_mem_total_KB          # 计算使用量
                    device_sdcard_available_percent = 100 * device_sdcard_available_KB / device_sdcard_total_KB 
                    device_rootdir_available_percent = 100 * device_rootdir_available_KB / device_rootdir_total_KB
                    device_swap_available_percent = 100 * device_swap_available_KB / device_swap_total_KB    



                    writelog(script_filename,script_PID,1,"当前获取的内存信息：")
                    writelog(script_filename,script_PID,1,"运行内存：已用%sMB/可用%sMB/总共%sMB(剩余%s%s)"%(round(device_mem_used_KB/KB_in_1MB,2),
                        round(device_mem_available_KB/KB_in_1MB,2),round(device_mem_total_KB/KB_in_1MB,2),round(device_mem_available_percent,2),"%"))
                    writelog(script_filename,script_PID,1,"交换空间：已用%sMB/可用%sMB/总共%sMB(剩余%s%s)"%(round(device_swap_used_KB/KB_in_1MB,2),
                        round(device_swap_available_KB/KB_in_1MB,2),round(device_swap_total_KB/KB_in_1MB,2),round(device_swap_available_percent,2),"%"))
                    writelog(script_filename,script_PID,1,"根目录：已用%sMB/可用%sMB/总共%sMB(剩余%s%s)"%(round(device_rootdir_used_KB/KB_in_1MB,2),
                        round(device_rootdir_available_KB/KB_in_1MB,2),round(device_rootdir_total_KB/KB_in_1MB,2),round(device_rootdir_available_percent,2),"%"))
                    writelog(script_filename,script_PID,1,"存储空间：已用%sMB/可用%sMB/总共%sMB(剩余%s%s)"%(round(device_sdcard_used_KB/KB_in_1MB,2),
                        round(device_sdcard_available_KB/KB_in_1MB,2),round(device_sdcard_total_KB/KB_in_1MB,2),round(device_sdcard_available_percent,2),"%"))
                    print()
                    memory_usage_display = ""
                    print("------------------运行内存----------------") 
                    if running_on_win11:
                        for i in range((round((100-device_mem_available_percent)/2.5))):# 显示内存
                            memory_usage_display = "%s■"%memory_usage_display
                    else:
                        for i in range((round((100-device_mem_available_percent)/5))):
                            memory_usage_display = "%s■"%memory_usage_display
                    memory_usage_display = memory_usage_display.ljust(40," ")
                    print(memory_usage_display,"%s%s"%(round(device_mem_available_percent,2),"%剩余"))
                    print("------------------------------------------") 
                    print("[已用%sMB/可用%sMB/总共%sMB]"%(round(device_mem_used_KB/KB_in_1MB,2),
                        round(device_mem_available_KB/KB_in_1MB,2),round(device_mem_total_KB/KB_in_1MB,2)))

                    print()
                    memory_usage_display = ""        
                    print("------------------存储内存----------------") 
                    if running_on_win11:
                        for i in range((round((100-device_sdcard_available_percent)/2.5))):# 显示储存
                            memory_usage_display = "%s■"%memory_usage_display
                    else:
                        for i in range((round((100-device_sdcard_available_percent)/5))):
                            memory_usage_display = "%s■"%memory_usage_display
                    memory_usage_display = memory_usage_display.ljust(40," ")
                    print(memory_usage_display,"%s%s"%(round(device_sdcard_available_percent,2),"%剩余"))
                    print("------------------------------------------") 
                    print("[已用%sGB/可用%sGB/总共%sGB]"%(round(device_sdcard_used_KB/KB_in_1MB/MB_in_1GB,2),
                        round(device_sdcard_available_KB/KB_in_1MB/MB_in_1GB,2),round(device_sdcard_total_KB/KB_in_1MB/MB_in_1GB,2)))

                    print()
                    memory_usage_display = ""
                    print("-----------------根目录内存---------------") 
                    if running_on_win11:
                        for i in range((round((100-device_rootdir_available_percent)/2.5))):# 显示运存
                            memory_usage_display = "%s■"%memory_usage_display
                    else:
                        for i in range((round((100-device_rootdir_available_percent)/5))):
                            memory_usage_display = "%s■"%memory_usage_display
                    memory_usage_display = memory_usage_display.ljust(40," ")
                    print(memory_usage_display,"%s%s"%(round(device_rootdir_available_percent,2),"%剩余"))
                    print("------------------------------------------") 
                    print("[已用%sMB/可用%sMB/总共%sMB]"%(round(device_rootdir_used_KB/KB_in_1MB,2),
                        round(device_rootdir_available_KB/KB_in_1MB,2),round(device_rootdir_total_KB/KB_in_1MB,2)))

                    print()
                    memory_usage_display = ""
                    print("------------------交换空间----------------") 
                    if running_on_win11:
                        for i in range((round((100-device_swap_available_percent)/2.5))):# 显示储存
                            memory_usage_display = "%s■"%memory_usage_display
                    else:
                        for i in range((round((100-device_swap_available_percent)/5))):
                            memory_usage_display = "%s■"%memory_usage_display
                    memory_usage_display = memory_usage_display.ljust(40," ")
                    print(memory_usage_display,"%s%s"%(round(device_swap_available_percent,2),"%剩余"))
                    print("------------------------------------------") 
                    print("[已用%sMB/可用%sMB/总共%sMB]"%(round(device_swap_used_KB/KB_in_1MB,2),
                        round(device_swap_available_KB/KB_in_1MB,2),round(device_swap_total_KB/KB_in_1MB,2)))   
                    pause(True)             

                    print("\n--------------电池信息-------------")
                    output = runcommand("adb shell dumpsys battery","UTF-8",False)
                    writelog(script_filename,script_PID,1,"获电池取信息......")
                    device_ac_powered = False
                    device_dc_powered = False
                    device_wireless_powered = False
                    if not output.find("AC powered: ") == -1:       # 交流充电
                        device_ac_powered = output[output.find("AC powered: "):].split("\n")[0].split(":")[1]
                        if device_ac_powered.find("false") == -1:
                            device_ac_powered = True
                        else:
                            device_ac_powered = False
                    
                    if not output.find("USB powered:") == -1:      # 直流充电
                        device_dc_powered = output[output.find("USB powered:"):].split("\n")[0].split(":")[1]
                        if device_dc_powered.find("false") == -1:
                            device_dc_powered = True
                        else:
                            device_ac_powered = False

                    if not output.find("Wireless powered: ") == -1: # 无线充电
                        device_wireless_powered = output[output.find("Wireless powered: "):].split("\n")[0].split(":")[1]
                        if device_wireless_powered.find("false") == -1:
                            device_wireless_powered = True
                        else:
                            device_wireless_powered = False

                    if not output.find("level: ") == -1:
                        device_current_battery_level = int(output[output.find("level: "):].split("\n")[0].split(":")[1][1:])
                    else:
                        device_current_battery_level = "未知"
                    
                    if not output.find("health: ") == -1:
                        device_battery_health_status = int(output[output.find("health: "):].split("\n")[0].split(":")[1][1:])
                    else:
                        device_battery_health_status = -1

                    if not output.find("scale: ") == -1:
                        device_battery_toplevel = int(output[output.find("scale: "):].split("\n")[0].split(":")[1][1:])
                    else:
                        device_battery_toplevel = 100

                    if not output.find("temperature: ") == -1:
                        device_battery_temperature = int(output[output.find("temperature: "):].split("\n")[0].split(":")[1][1:])
                    else:
                        device_battery_temperature = "未知"
                    
                    if not output.find("voltage: ") == -1:
                        device_battery_voltage = int(output[output.find("  voltage: "):].split("\n")[0].split(":")[1][1:])
                        # 这里要寻找后面有两个空格的，因为还有一项叫做Max charging voltage（最大充电电压）也包含这个
                    else:
                        device_battery_voltage = "未知"
                    
                    if device_ac_powered:
                        print("充电状态：交流充电")
                        writelog(script_filename,script_PID,1,"电池正在进行交流充电。")
                    elif device_dc_powered:
                        print("充电状态：直流充电")
                        writelog(script_filename,script_PID,1,"电池正在进行直流充电。")
                    elif device_wireless_powered:
                        print("充电状态：无线充电")
                        writelog(script_filename,script_PID,1,"电池正在进行无线充电。")
                    else:
                        print("充电状态：不在充电")
                        writelog(script_filename,script_PID,1,"电池不在充电。")

                    print("当前电量：%s/%s"%(device_current_battery_level,device_battery_toplevel))
                    writelog(script_filename,script_PID,1,"电池当前的电量：%s/%s"%(device_current_battery_level,device_battery_toplevel))
                    
                    if device_battery_health_status == 2:
                        print("电池健康状态：良好")
                        writelog(script_filename,script_PID,1,"电池的状态良好。")
                    elif device_battery_health_status == -1:
                        writelog(script_filename,script_PID,1,"电池的状态暂时未知。")
                        print("电池健康状态：未知")
                    else:
                        writelog(script_filename,script_PID,1,"电池的状态较差。")
                        print("电池健康状态：较差")
                    device_battery_voltage /= 1000
                    device_battery_temperature /= 10
                    writelog(script_filename,script_PID,1,"电池当前温度为%s摄氏度。"%device_battery_temperature)
                    print("电池温度：%s摄氏度"%device_battery_temperature)
                    writelog(script_filename,script_PID,1,"电池当前的电压为%sV。"%device_battery_voltage)
                    print("电池电压：%sV"%device_battery_voltage)
                    print("\n完成！（按任意键返回菜单）")
                    pause(False)

                    

                else:
                    print("你貌似输错了......按任意键返回菜单")
                    pause(False)
                    continue

        elif inputmsg == "3":
            os.system("title 真的啥也不是啊的工具箱-安装应用")
            while True:
                writelog(script_filename,script_PID,1,"进入了安装应用板块（3）。")
                showmsgbox("安装应用","请确定你已经解开了push锁（详情见功能6-3）！\n接下来这个脚本会循环执行，除非输入数字0\n请输入安装包所在的路径或者把安装包拖进这个窗口\n\
输入完路径或者拖入窗口后按一下回车开始安装")
                writelog(script_filename,script_PID,1,"请求用户输入路径......")
                inputmsg = input("安装包路径：")
                writelog(script_filename,script_PID,1,"获得的路径：%s"%inputmsg)
                if inputmsg == "0":
                    break
                print("\n将文件复制到此文件夹......")
                if inputmsg[0:1] == "'" and inputmsg[-1:] == "'":
                    inputmsg = inputmsg[1:]
                    inputmsg = inputmsg[0:-1]
                    inputmsg = "\"%s\""%inputmsg
                writelog(script_filename,script_PID,1,"复制文件到%s\\current_installation.apk......"%cache_path)
                returncode = runcommand("copy %s %s\\current_installation.apk"%(inputmsg,cache_path),"ANSI",True,True,True)
                if not returncode == 0:
                    if returncode == 4:
                        print("写文件时出现了错误......盘满了？ ")
                        writelog(script_filename,script_PID,1,"写文件时出现了错误......")
                    if returncode == 3:
                        print("预置的错误终止了操作......")
                        writelog(script_filename,script_PID,1,"预置错误终止了操作.....")
                    if returncode == 2:
                        print("你通过ctrl+c终止了操作......")
                        writelog(script_filename,script_PID,1,"通过ctrl+c终止了操作......（脚本怎么还活着？？？）")
                    if returncode == 1:
                        print("未找到此文件......")
                        writelog(script_filename,script_PID,1,"未找到此文件......")
                    writelog(script_filename,script_PID,1,"按任意键后重新执行......")
                    pause(True)
                    continue
                print("完成！（步骤1/5）")
                writelog(script_filename,script_PID,1,"步骤1/5已完成。")
                print("\n传输文件到手表里......")
                writelog(script_filename,script_PID,1,"将文件传输进手表......")
                waitforadbdevice(True)
                output = runcommand("adb push %s\\current_installation.apk /sdcard/current_installation.apk"%cache_path)
                if "error" in output:
                    writelog(script_filename,script_PID,1,"传输貌似失败了......")
                    print("传输貌似失败了......")
                    if "failed to read copy response" in output == -1:
                        writelog(script_filename,script_PID,1,"可能是因为中途断开连接，将会通知用户。")
                        print("可能是传输中途断开连接了......")
                    if "read from device" in output == -1:
                        writelog(script_filename,script_PID,1,"先解开Push锁再来吧......")
                        print("先解开Push锁再来吧......（详情见功能6-3）")
                    pause(True)
                    continue
                else:
                    print("传输成功！（步骤2/5）")
                    writelog(script_filename,script_PID,1,"传输完成！")

                
                writelog(script_filename,script_PID,1,"步骤2/5已完成。")

                create_install_session_tries = 0

                while create_install_session_tries <= 3:
                    writelog(script_filename,script_PID,1,"创建安装进程......")
                    print("\n创建安装进程......")

                    output = runcommand("adb shell pm install-create")
                    if not output.find("Success") == -1:
                        writelog(script_filename,script_PID,1,"进程创建成功，获取进程编号......")
                        print("进程创建成功，获取进程编号......")
                        install_session_id = output.split("[")[1]
                        install_session_id = install_session_id.split("]")[0]
                        if install_session_id.isdigit():
                            install_session_id = int(install_session_id)
                            break
                        else:
                            create_install_session_tries += 1
                            writelog(script_filename,script_PID,2,"进程编号读取失败......将会进行第%d/3次重试"%create_install_session_tries)
                            print("进程编号读取失败......将会进行第%d/3次重试"%create_install_session_tries)
                            continue

                    else:
                        create_install_session_tries += 1
                        writelog(script_filename,script_PID,2,"进程创建失败或者没有获取到正确的输出......将会进行第%d/3次重试"%create_install_session_tries)
                        print("进程创建失败或者没有获取到正确的输出......将会进行第%d/3次重试"%create_install_session_tries)
                        continue

                if create_install_session_tries >= 3:
                    pause("获取进程ID失败......试着打开手表的串口？（按任意键继续）")
                    writelog(script_filename,script_PID,3,"进程创建失败......安装失败！")

                print("获取到的进程ID:%d"%install_session_id)
                writelog(script_filename,script_PID,1,"进程创建完成！")
                print("完成！（步骤3/5）")
                writelog(script_filename,script_PID,1,"步骤3/5已完成。")
                print("\n写入安装包......")
                writelog(script_filename,script_PID,1,"写入安装包......")

                output = runcommand("adb shell pm install-write %d com.justnothing /sdcard/current_installation.apk"%install_session_id)
                if "No such file or directory" in output:
                    writelog(script_filename,script_PID,3,"读取和写入安装包时未找到文件......安装失败！")
                    pause("在手表内没有找到刚刚传输的文件......可能是adb push出问题了，\n传输文件到手表的那个操作的输出中可能会有问题的描述\n（按任意键继续）")
                    continue
                elif "Failed to write" in output:
                    writelog(script_filename,script_PID,3,"读取和写入安装包时内存不足......安装失败！")
                    pause("写入失败了......是不是手表内存满了？\n（按任意键继续）")
                    continue

                if str(output.split(" ")[2]).isdigit():
                    writelog(script_filename,script_PID,1,"完成，本次写入了%s字节。"%output.split(" ")[2])
                    print("完成，本次写入了%s字节。"%output.split(" ")[2],end="")
                    streamed_bytes = int(output.split(" ")[2])
                    if streamed_bytes in range(B_in_1KB,B_in_1KB*KB_in_1MB):
                        print("（%sKB）"%round(streamed_bytes/B_in_1KB,2))
                    elif streamed_bytes in range(B_in_1KB*KB_in_1MB,B_in_1KB*KB_in_1MB*MB_in_1GB):
                        print("（%sMB）"%round(streamed_bytes/B_in_1KB/KB_in_1MB,2))
                    elif streamed_bytes > B_in_1KB*KB_in_1MB/MB_in_1GB:
                        print("（%sGB）"%round(streamed_bytes/B_in_1KB/KB_in_1MB/MB_in_1GB,2))
                    else:
                        print()

                    if streamed_bytes < 10000:
                        writelog(script_filename,script_PID,2,"安装包小得有点过分......可能会出现未知问题")
                        print("这安装包有点小啊......是认真的吗？")
                else:
                    print("没有获取到正确的写入字节数......可能出错了，但还是会继续")
                writelog(script_filename,script_PID,1,"步骤4/5已完成。")
                print("完成！（步骤4/5）")
                print("\n最后一步：确认安装")
                writelog(script_filename,script_PID,1,"最后一步：确认安装")
                output = runcommand("adb shell pm install-commit %s"%install_session_id,showoutput=False)
                os.remove("cache\\current_installation.apk")
                runcommand("adb shell rm /sdcard/current_installation.apk",showoutput=False)
                if "Success" in output:
                    for i in range(windowcharwidth):print("-",end="")
                    print()
                    print("安装成功！".rjust(round((windowcharwidth/2)+1)," "))
                    for i in range(windowcharwidth):print("-",end="")
                    print()
                    writelog(script_filename,script_PID,1,"安装成功！")
                else:
                    for i in range(windowcharwidth):print("-",end="")
                    print()
                    print("安装失败！".rjust((round(windowcharwidth/2)+1)," "))
                    for i in range(windowcharwidth):print("-",end="")
                    writelog(script_filename,script_PID,1,"安装失败！")
                    print()
                    print("错误信息：%s"%output)
                    print("\t",end="")
                    if "INSTALL_FAILED_ALREADY_EXISTS" in output:
                        print("这个软件已经安装过了......")
                    elif "INSTALL_FAILED_INVALID_APK" in output:
                        print("这个apk文件无效......")
                    elif "INSTALL_FAILED_INSUFFICIENT_STORAGE" in output:
                        print("手表的空间不足......试着清理手表的空间？")
                    elif "INSTALL_FAILED_INVALID_URI" in output:
                        print("安装过程中apk名无效......试着把错误信息复制给开发者？")
                    elif "INSTALL_FAILED_NO_SHARED_USER" in output:
                        print("软件所请求的共享用户不存在......可能是手表不兼容，试着在Androidmanifest.xml里面把sharedUserId一行删掉？说不定真有用")
                    elif "INSTALL_FAILED_UPDATE_INCOMPATIBLE" in output:
                        print("软件安装升级失败......可能是已经安装过了或者卸载了但数据没清干净并且签名对不上，试着重新卸载或者清理数据？")
                    elif "INSTALL_FAILED_SHARED_USER_INCOMPATIBLE" in output:
                        print("请求共享用户时签名不一致......可能是手表不兼容？\n\t还有，覆盖安装系统应用估计是行不通的")
                    elif "INSTALL_FAILED_MISSING_SHARED_LIBRARY" in output:
                        print("设备缺少软件需要的共享库......可能是手表不兼容？	")
                    elif "INSTALL_FAILED_REPLACE_COULDNT_DELETE" in output:
                        print("替换文件时无法删除......可能是系统出问题了，再试一次？")
                    elif "INSTALL_FAILED_DEXOPT" in output:
                        print("dex验证失败......可能是软件有问题或者空间不够了？")
                    elif "INSTALL_FAILED_OLDER_SDK" in output:
                        print("软件所要求的系统版本太低了......在这里装不了")
                    elif "INSTALL_FAILED_NEWER_SDK" in output:
                        print("软件所要求的系统版本太高了......在这里装不了")
                    elif "INSTALL_PARSE_FAILED_UNEXPECTED_EXCEPTION" in output:
                        print("解析包时遇到了未知问题......可能是软件不兼容或者你丢进来的不是个apk文件？")
                    elif "INSTALL_FAILED_CONFLICTING_PROVIDER" in output:
                        print("这个软件里使用了设备里已经存在的内容提供器（ContentProvider），安装不了")
                    elif "INSTALL_FAILED_TEST_ONLY" in output:
                        print("这个应用仅供测试，不用正经的install安装不了（可以试着自己用install命令,记得加-t参数）")
                    elif "INSTALL_FAILED_CPU_ABI_INCOMPATIBLE" in output:
                        print("这个应用与CPU不兼容......安装不了")
                    elif "INSTALL_FAILED_MISSING_FEATURE" in output:
                        print("应用使用了设备不可用的功能......")
                    elif "INSTALL_FAILED_CONTAINER_ERROR" in output:
                        print("文件传输（应该是）时出现了错误......可能是签名有问题，重新给安装包签名？")
                    elif "INSTALL_FAILED_INVALID_INSTALL_LOCATION" in output:
                        print("软件不能被安装到此位置......\n\t（不对啊，为什么会出现这奇葩错误）")
                    elif "INSTALL_FAILED_MEDIA_UNAVAILABLE" in output:
                        print("软件安装位置不可用......\n\t这又是什么新奇的错误，从没见过手表会有其他设备的）")
                    elif "INSTALL_FAILED_VERIFICATION_TIMEOUT" in output:
                        print("验证安装包超时......")
                    elif "INSTALL_FAILED_VERIFICATION_FAILURE" in output:
                        print("验证安装包失败......")
                    elif "INSTALL_FAILED_PACKAGE_CHANGED" in output:
                        print("软件包被替换了......可能是软件包在安装过程中被修改了？（我也不确定）")
                    elif "INSTALL_FAILED_UID_CHANGED" in output:
                        print("以前安装该应用时与分配的UID与本次不一致......试着清除以前安装过的残留文件？")
                    elif "INSTALL_FAILED_VERSION_DOWNGRADE" in output:
                        print("已经安装过更高的版本了......试着把它卸载了？")
                    elif "INSTALL_FAILED_PERMISSION_MODEL_DOWNGRADE" in output:
                        print("已安装 target SDK 支持运行时权限的同名应用，要安装的版本不支持运行时权限（网上搜的，听起来很高级）")
                    elif "INSTALL_PARSE_FAILED_NOT_APK" in output:
                        print("这个文件不是apk......（啊？？？？）")
                    elif "INSTALL_PARSE_FAILED_BAD_MANIFEST" in output:
                        print("无法解析软件包中的AndroidManifest.xml文件......")
                    elif "INSTALL_PARSE_FAILED_NO_CERTIFICATES" in output:
                        print("安装包没有签名......给它签一个名？")
                    elif "INSTALL_PARSE_FAILED_INCONSISTENT_CERTIFICATES" in output:
                        print("应用的签名与已安装过的不一致......卸载以前的版本试试？")
                    elif "INSTALL_PARSE_FAILED_CERTIFICATE_ENCODING" in output:
                        print("Certificate（证书？）解码失败......")
                    elif "INSTALL_PARSE_FAILED_BAD_PACKAGE_NAME" in output:
                        print("安装包中的AndroidManifest.xml里没有或者使用了无效的包名......（软件的锅）")
                    elif "INSTALL_PARSE_FAILED_BAD_SHARED_USER_ID" in output:
                        print("安装包中的AndroidManifest.xml里指定了无效的共享用户ID......")
                    elif "INSTALL_PARSE_FAILED_MANIFEST_MALFORMED" in output:
                        print("解析 manifest 文件时遇到结构性错误（网上搜的，也是软件的锅）")
                    elif "INSTALL_PARSE_FAILED_MANIFEST_EMPTY" in output:
                        print("在 manifest 文件里找不到找可操作标签（instrumentation 或 application）（这也是网上搜的，也是软件的锅）")
                    elif "INSTALL_FAILED_INTERNAL_ERROR" in output:
                        print("系统出错了......")
                    elif "INSTALL_FAILED_USER_RESTRICTED" in output:
                        print("此用户被限制安装应用了......(?)")
                    elif "INSTALL_FAILED_DUPLICATE_PERMISSION" in output:
                        print("应用定义的权限已经存在了......")
                    elif "INSTALL_FAILED_NO_MATCHING_ABIS" in output:
                        print("这个软件和设备的CPU不兼容......")
                    elif "INSTALL_CANCELED_BY_USER" in output:
                        print("安装被用户取消了......（？？？？？？）")
                    elif "INSTALL_FAILED_ACWF_INCOMPATIBLE" in output:
                        print("应用与设备不兼容........")
                    elif "is the system running?" in output:
                        print("系统还未运行，请稍后再试试......")
                    else:
                        print("没见过的新奇错误，发给开发者看看？")

                    if "INSTALL_FAILED_ALREADY_EXISTS" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个软件已经安装过了......将会跳过.")
                    elif "INSTALL_FAILED_INVALID_APK" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个apk文件无效......")
                    elif "INSTALL_FAILED_INSUFFICIENT_STORAGE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：手表的空间不足......试着清理手表的空间？")
                    elif "INSTALL_FAILED_INVALID_URI" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：安装过程中apk名无效......试着把错误信息复制给开发者？")
                    elif "INSTALL_FAILED_NO_SHARED_USER" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所请求的共享用户不存在......可能是手表不兼容，试着在Androidmanifest.xml里面把sharedUserId一行删掉？说不定真有用")
                    elif "INSTALL_FAILED_UPDATE_INCOMPATIBLE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件安装升级失败......可能是已经安装过了或者卸载了但数据没清干净并且签名对不上，试着重新卸载或者清理数据？")
                    elif "INSTALL_FAILED_SHARED_USER_INCOMPATIBLE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：请求共享用户时签名不一致......可能是手表不兼容？\n\t还有，覆盖安装系统应用估计是行不通的")
                    elif "INSTALL_FAILED_MISSING_SHARED_LIBRARY" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：设备缺少软件需要的共享库......可能是手表不兼容？	")
                    elif "INSTALL_FAILED_REPLACE_COULDNT_DELETE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：替换文件时无法删除......可能是系统出问题了，再试一次？")
                    elif "INSTALL_FAILED_DEXOPT" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：dex验证失败......可能是软件有问题或者空间不够了？")
                    elif "INSTALL_FAILED_OLDER_SDK" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所要求的系统版本太低了......在这里装不了")
                    elif "INSTALL_FAILED_NEWER_SDK" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所要求的系统版本太高了......在这里装不了")
                    elif "INSTALL_PARSE_FAILED_UNEXPECTED_EXCEPTION" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：解析包时遇到了未知问题......可能是软件不兼容或者你丢进来的不是个apk文件？")
                    elif "INSTALL_FAILED_CONFLICTING_PROVIDER" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个软件里使用了设备里已经存在的内容提供器（ContentProvider），安装不了")
                    elif "INSTALL_FAILED_TEST_ONLY" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个应用仅供测试，不用正经的install安装不了（可以试着自己用install命令,记得加-t参数）")
                    elif "INSTALL_FAILED_CPU_ABI_INCOMPATIBLE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个应用与CPU不兼容......安装不了")
                    elif "INSTALL_FAILED_MISSING_FEATURE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：应用使用了设备不可用的功能......")
                    elif "INSTALL_FAILED_CONTAINER_ERROR" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：文件传输（应该是）时出现了错误......可能是签名有问题，重新给安装包签名？")
                    elif "INSTALL_FAILED_INVALID_INSTALL_LOCATION" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件不能被安装到此位置......\n\t（不对啊，为什么会出现这奇葩错误）")
                    elif "INSTALL_FAILED_MEDIA_UNAVAILABLE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件安装位置不可用......\n\t这又是什么新奇的错误，从没见过手表会有其他设备的）")
                    elif "INSTALL_FAILED_VERIFICATION_TIMEOUT" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：验证安装包超时......")
                    elif "INSTALL_FAILED_VERIFICATION_FAILURE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：验证安装包失败......")
                    elif "INSTALL_FAILED_PACKAGE_CHANGED" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：软件包被替换了......可能是软件包在安装过程中被修改了？（我也不确定）")
                    elif "INSTALL_FAILED_UID_CHANGED" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：以前安装该应用时与分配的UID与本次不一致......试着清除以前安装过的残留文件？")
                    elif "INSTALL_FAILED_VERSION_DOWNGRADE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：已经安装过更高的版本了......试着把当前的版本卸载了？")
                    elif "INSTALL_FAILED_PERMISSION_MODEL_DOWNGRADE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：已安装 target SDK 支持运行时权限的同名应用，要安装的版本不支持运行时权限（网上搜的，听起来很高级）")
                    elif "INSTALL_PARSE_FAILED_NOT_APK" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个文件不是apk......（啊？？？？）")
                    elif "INSTALL_PARSE_FAILED_BAD_MANIFEST" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：无法解析软件包中的AndroidManifest.xml文件......")
                    elif "INSTALL_PARSE_FAILED_NO_CERTIFICATES" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包没有签名......给它签一个名？")
                    elif "INSTALL_PARSE_FAILED_INCONSISTENT_CERTIFICATES" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：应用的签名与已安装过的不一致......卸载以前的版本试试？")
                    elif "INSTALL_PARSE_FAILED_CERTIFICATE_ENCODING" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：Certificate（证书？）解码失败......")
                    elif "INSTALL_PARSE_FAILED_BAD_PACKAGE_NAME" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包中的AndroidManifest.xml里没有或者使用了无效的包名......（软件的锅）")
                    elif "INSTALL_PARSE_FAILED_BAD_SHARED_USER_ID" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包中的AndroidManifest.xml里指定了无效的共享用户ID......")
                    elif "INSTALL_PARSE_FAILED_MANIFEST_MALFORMED" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：解析 manifest 文件时遇到结构性错误（网上搜的，也是软件的锅）")
                    elif "INSTALL_PARSE_FAILED_MANIFEST_EMPTY" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：在 manifest 文件里找不到找可操作标签（instrumentation 或 application）（这也是网上搜的，也是软件的锅）")
                    elif "INSTALL_FAILED_INTERNAL_ERROR" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：系统出错了......")
                    elif "INSTALL_FAILED_USER_RESTRICTED" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：此用户被限制安装应用了......(?)")
                    elif "INSTALL_FAILED_DUPLICATE_PERMISSION" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：应用定义的权限已经存在了......")
                    elif "INSTALL_FAILED_NO_MATCHING_ABIS" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：这个软件和设备的CPU不兼容......")
                    elif "INSTALL_CANCELED_BY_USER" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：安装被用户取消了......（？？？？？？）")
                    elif "INSTALL_FAILED_ACWF_INCOMPATIBLE" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：应用与设备不兼容........")
                    elif "is the system running?" in output:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：系统还未运行，请稍后再试试")
                    else:
                        writelog(script_filename,script_PID,1,"错误原因和解决方案：没见过的新奇错误，发给开发者看看？")
                pause()


        elif inputmsg == "4":
            os.system("title 真的啥也不是啊的工具箱-刷机工具箱")
            while True:
                cls()
                writelog(script_filename,script_PID,1,"进入了一键刷机工具箱板块（4）。")
                cls
                loadfunctionmenu("刷机工具箱", "这个板块是整个工具箱里面最不靠谱的一个板块（我主攻adb的）\n所以这个板块除了一键root和读取分区的功能建议都不要用（等我测试好再说吧）",
                    "想要先逝逝哪个功能？", {1:"提取指定的分区（暂未完工）", 2:"进行一键root（部分开放）", 3:"尝试使用备份救砖（暂未开放）"},
                    "注：在刷机中不要断开连接，不然就得救砖了（方法在1-3，较粗略，建议询问大佬）")
                os.system("title 真的啥也不是啊的工具箱-进行root")
                inputmsg = input("你的选项：")
                
                if inputmsg == "0":
                    break

                elif inputmsg == "1":
                    pause("还暂未完工......再等等？（按任意键返回菜单）")
                    continue

                elif inputmsg == "2":
                    while True:
                        writelog(script_filename,script_PID,1,"进入了刷机工具箱板块（4）中的一键root功能（2）。")
                        showmsgbox("进行root","等待设备连接......")
                        waitforadbdevice(False,False)
                        if len(runcommand("adb devices",showoutput=False).splitlines()) > 2:
                            writelog(script_filename,script_PID,1,"连接了多个设备，将会提示用户......")
                            print("请确保只连接一个设备！")
                            pause(True)
                        writelog(script_filename,script_PID,1,"获取型号和版本号......")
                        device_system_version = getprop("ro.product.current.softversion")
                        device_model = getprop("ro.product.model")
                        writelog(script_filename,script_PID,1,"当前连接的设备：%s-%s"%(device_model,device_system_version))
                        print("当前连接的设备：%s-%s"%(device_model,device_system_version))
                        print("但是，注意！")
                        writelog(script_filename,script_PID,1,"完成，显示警告信息......")
                        if not noflashlight: 
                            writelog(script_filename,script_PID,1,"闪烁......")
                            for i in range(4):
                                time.sleep(0.15)
                                os.system("color 7C")
                                time.sleep(0.15)
                                os.system("color C7")
                            os.system("color %s"%defaultcolor)
                        cecho("{FC}请确保你的手表的处于以下版本！！！{07}{\\n}\
    低版本：{\\n}\
    {\\t}暂未开放\
    高版本：{\\n}\
    {\\t}Z6巅峰版:{\\t}{A0}1.4.2{07}或{A0}2.3.0{07}{\\n}\
    {\\t}Z7：{\\t}{\\t}{A0}1.7.2{07}或{A0}2.0.0{07}{\\n}\
    {\\t}Z7A：{\\t}{\\t}{E0}1.4.0{07}{\\n}\
    {\\t}Z8：{\\t}{\\t}{A0}2.2.1{07}{\\n}\
    {\\t}Z8少年版:{\\t}{A0}2.2.1{07}{\\n}\
    {\\n}除了已经通过测试的几个版本，其他的我真的没把握完全成功\
    {\\n}（......别看我，这我真不负责的）{\\n}\
    ")
                        print("显示为绿色的为已通过测试，黄色为未测试，红色为未通过测试")
                        print("手表最好是刚降完级并且没有插卡，处于未绑定状态的，不然很难搞")
                        print("如果看到型号和版本号没加载出来或者有问题不要开始！！（不然会炸）")
                        print("当前连接的设备：%s-%s"%(device_model,device_system_version))
                        if (device_model,device_system_version) == ("Z6_DFB","1.4.2"):
                            writelog(script_filename,script_PID,1,"当前为高版本，已经开放......")
                            cecho("虽然说当前版本已经经过了测试，但还是不敢保证{7c}一定（在外界干扰下）会成功{%s}{\\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z6_DFB","2.3.0"):
                            writelog(script_filename,script_PID,1,"当前为高版本，已经开放......")
                            cecho("虽然说当前版本已经经过了测试，但还是不敢保证{7c}一定（在外界干扰下）会成功{%s}{\\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z7","2.0.0"):
                            writelog(script_filename,script_PID,1,"当前为高版本，已经开放......")
                            cecho("虽然说当前版本已经经过了测试，但还是不敢保证{7c}一定（在外界干扰下）会成功{%s}{\\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z8","2.2.1"):
                            writelog(script_filename,script_PID,1,"当前为高版本，已经开放......")
                            cecho("虽然说当前版本已经经过了测试，但还是不敢保证{7c}一定（在外界干扰下）会成功{%s}{\\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z8_SNB","2.2.1"):
                            writelog(script_filename,script_PID,1,"当前为高版本，已经开放......")
                            cecho("虽然说当前版本已经经过了测试，但还是不敢保证{7c}一定（在外界干扰下）会成功{%s}{\\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z7","1.7.2"):
                            writelog(script_filename,script_PID,1,"当前为高版本，仍在测试......")
                            cecho("当前版本还{7c}暂未经过测试{%s}，不敢保证一定会成功{\n}"%defaultcolor)
                        elif (device_model,device_system_version) == ("Z7A","1.4.0"):
                            writelog(script_filename,script_PID,1,"当前为高版本，仍在测试......")
                            cecho("当前版本还{7c}暂未经过测试{%s}，不敢保证一定会成功{\n}"%defaultcolor)    
                        else:
                            writelog(script_filename,script_PID,1,"当前版本号不正常......")
                            print("当前版本号貌似不对......要重新检测吗？（yes为是，其他取消）")
                            writelog(script_filename,script_PID,1,"询问用户是否重新检测......")
                            if choose(["yes","no"]) == 1:
                                writelog(script_filename,script_PID,1,"重新检测......")
                                continue 
                            else:
                                writelog(script_filename,script_PID,1,"返回上级......")
                                pause("那么，按任意键返回菜单......")
                                break
                        writelog(script_filename,script_PID,1,"询问用户是否继续......")
                        print("要继续吗？（yes为是，其他为否）")
                        if not choose(["yes","no"]) == 1:
                            writelog(script_filename,script_PID,1,"用户拒绝继续，将会在按任意键后返回上级......")
                            pause("那么，按任意键返回菜单......")
                            break
                        writelog(script_filename,script_PID,1,"那么将会开始......")
                        print("那么，开始吧！")
                        cecho("记住，在整个操作过程中，除了要求操作的部分，{04}千万不要让手表与电脑断开连接！！！{%s}{\n}"%defaultcolor)
                        print("\n将设备重启到9008......")
                        writelog(script_filename,script_PID,1,"将设备重启到9008......")
                        output = runcommand("adb reboot edl")
                        while True:
                            print("\n等待3秒后检测设备......")
                            writelog(script_filename,script_PID,1,"等待3秒后检测设备......")
                            time.sleep(3.0)
                            output = runcommand("lsusb")
                            if output == "" or output.isspace():
                                print("暂未检测到设备......将会重试")
                                writelog(script_filename,script_PID,2,"暂未检测到设备......将会重试")
                                continue
                            elif "QDLoader 9008" in output:
                                print("已找到设备，读取端口号......")
                                writelog(script_filename,script_PID,1,"已找到设备，读取端口号......")
                                device_qdloader_portnum = str(output.split("COM")[1]).split(")")[0]
                                writelog(script_filename,script_PID,1,"当前寻找到的端口号：COM%s。"%device_qdloader_portnum)
                                print("当前寻找到的端口号：COM%s。"%device_qdloader_portnum)
                                if not device_qdloader_portnum.isdigit():
                                    print("端口号读取失败......将会重试")
                                    writelog(script_filename,script_PID,2,"端口号读取失败......将会重试")
                                    continue
                                else:
                                    device_qdloader_portnum = int(device_qdloader_portnum)
                                    print("完成！（步骤1/7）")
                                    writelog(script_filename,script_PID,1,"步骤1/7已完成。")
                                    break
                            elif "90B8" in output:
                                print("找到了，但还处于正常模式\n将会重启它到9008......")
                                writelog(script_filename,script_PID,1,"目前该设备还未重启到9008，将会试着重新重启......")
                                runcommand("adb reboot edl")
                                writelog(script_filename,script_PID,1,"完成，重新检测设备......")
                                print("完成，重新检测设备......")
                        time.sleep(2.0)
                        abandon_root = False
                        while True:
                            writelog(script_filename,script_PID,1,"发送分区表文件:firmware\\prog_emmc_firehose_8937_ddr_hisen.mbn......")
                            print("\n发送分区表文件:firmware\\prog_emmc_firehose_8937_ddr_hisen.mbn......")
                            print("--------------------输出--------------------")
                            output = runcommand("QSaharaServer -s 13:firmware\\prog_emmc_firehose_8937_ddr_hisen.mbn -p \\\\.\\COM%d"%\
                                device_qdloader_portnum,encodingtype="ANSI")
                            print("--------------------------------------------")
                            if "Error" in output or "ERROR" in output:
                                writelog(script_filename,script_PID,2,"检测到了异常的输出：")
                                print("貌似出错了......下面是可能的出错原因")
                                for output_line in str(output).splitlines():
                                    if "ERROR" in output_line.upper():
                                        writelog(script_filename,script_PID,2,output_line)
                                        print(output_line)
                                print("将输出发给开发者说不定能解决这个问题......")
                                print("要重新尝试吗？（yes为是，其他为否）")
                                writelog(script_filename,script_PID,1,"询问用户是否重试......")
                                abandon_root = False
                                choosenum = choose()
                                if choosenum == 1:
                                    writelog(script_filename,script_PID,1,"重试......")
                                    continue
                                else:
                                    abandon_root = True
                                    writelog(script_filename,script_PID,1,"按任意键后返回菜单......")
                                    pause("那么，按任意键返回菜单......")
                                    break
                            else:
                                writelog(script_filename,script_PID,1,"步骤2/7已完成。")
                                print("完成！（步骤2/7）")
                                break
                        if abandon_root:break
                        time.sleep(2.0)
                        writelog(script_filename,script_PID,1,"刷入镜像:firmware\\%s_%s.xml......"%(device_model,device_system_version))
                        print("\n刷入镜像:firmware\\%s_%s.xml......"%(device_model,device_system_version))
                        while True:
                            print("--------------------输出--------------------") # noprompt是不询问，showpercentage是展示百分比，setact..是设置活动分区（应该吧）
                            output = runcommand("""fh_loader --port=\\\\.\\COM%s --sendxml=%s_%s.xml --search_path=%s\\firmware\
        --noprompt --showpercentagecomplete --memoryname=eMMC --setactivepartition=0 --reset"""%\
                                (device_qdloader_portnum,device_model,device_system_version,currentdirectory),encodingtype="ANSI")
                            print("--------------------------------------------")
                            if "Error" in output or "ERROR" in output:
                                print("貌似出错了......下面是可能的出错原因")
                                writelog(script_filename,script_PID,2,"检测到了异常的输出：")
                                for output_line in str(output).splitlines():
                                    if "ERROR" in output_line.upper():
                                        print(output_line)
                                        writelog(script_filename,script_PID,2,output_line)
                                print("将输出发给开发者说不定能解决这个问题......")
                                print("要重新尝试吗？（yes为是，其他为否）")
                                writelog(script_filename,script_PID,1,"询问用户是否重试......")
                                abandon_root = False
                                choosenum = choose()
                                if choosenum == 1:
                                    writelog(script_filename,script_PID,1,"重试......")
                                    continue
                                else:
                                    abandon_root = True
                                    writelog(script_filename,script_PID,1,"按任意键后返回菜单......")
                                    pause("那么，按任意键返回菜单......")
                                    break
                            else:
                                print("完成！（步骤3/7）")
                                writelog(script_filename,script_PID,1,"步骤3/7已完成。")
                                break
                        if abandon_root:break
                        time.sleep(2)
                        writelog(script_filename,script_PID,1,"等待设备启动......")
                        print("\n等待设备启动......")
                        waitforadbdevice(False,False)
                        writelog(script_filename,script_PID,1,"获取magisk版本......")
                        magisk_version = runcommand("adb shell magisk -v",showoutput=False)
                        if magisk_version == "23.0:MAGISK":
                            print("Magisk 23.0 安装成功！")
                            writelog(script_filename,script_PID,1,"Magisk 23.0 安装成功！")
                        else:
                            writelog(script_filename,script_PID,1,"Magisk 23.0 安装失败......")
                            pause("Magisk貌似没有安装成功......试着把全部输出或者日志发给开发者？（日志在文件夹的data\\log里面）\n（按任意键返回菜单）")
                            continue
                        print("等待设备启动（45秒）......")
                        writelog(script_filename,script_PID,1,"等待设备启动（45秒）......")
                        print("如果发现设备已经完全开机（亮屏）可以按任意键继续")
                        os.system("timeout 45")
                        print("以pm install安装Magisk（一个root管理器）......")
                        writelog(script_filename,script_PID,1,"用一般pm法安装magisk......")
                        root_pm_install_tries = 0
                        root_pm_install_success = False
                        while root_pm_install_tries < 3:
                            root_pm_install_tries += 1
                            writelog(script_filename,script_PID,1,"进行%d/3次尝试......"%root_pm_install_tries)
                            print("\n进行%d/3次尝试......"%root_pm_install_tries)
                            print("--------------------输出--------------------")
                            output = runcommand("adb shell pm install magisk.apk")
                            print("--------------------------------------------")
                            if not "Success" in output:
                                writelog(script_filename,script_PID,2,"安装失败......再次尝试")
                                print("貌似没有成功......将会再次尝试")
                                continue
                            else:
                                root_pm_install_success = True
                                writelog(script_filename,script_PID,1,"安装成功！")
                                print("安装成功！")
                        if not root_pm_install_success:
                            print("""\npm install失败了，将会尝试以"三步法"安装Magisk......""")
                            writelog(script_filename,script_PID,1,"pm install失败，将会尝试以三步法安装Magisk......")
                        inputmsg = "magisk.apk"
                        root_general_install_tries = 0
                        root_general_install_success = True
                        while root_general_install_tries <= 3:
                            root_general_install_tries += 1
                            print("\n进行%d/3次尝试......"%root_general_install_tries)
                            writelog(script_filename,script_PID,1,"进行%d/3次尝试......"%root_general_install_tries)
                            writelog(script_filename,script_PID,1,"复制Magisk到%s\\current_installation.apk......"%cache_path)
                            returncode = runcommand("copy %s %s\\current_installation.apk"%(inputmsg,cache_path),"ANSI",True,True,True)
                            if not returncode == 0:
                                if returncode == 4:
                                    print("写文件时出现了错误......盘满了？ ")
                                    writelog(script_filename,script_PID,1,"写文件时出现了错误......")
                                if returncode == 3:
                                    print("预置的错误终止了操作......")
                                    writelog(script_filename,script_PID,1,"预置错误终止了操作.....")
                                if returncode == 2:
                                    print("你通过ctrl+c终止了操作......")
                                    writelog(script_filename,script_PID,1,"通过ctrl+c终止了操作......（脚本怎么还活着？？？）")
                                if returncode == 1:
                                    print("未找到此文件......")
                                    writelog(script_filename,script_PID,1,"未找到此文件......")
                                writelog(script_filename,script_PID,1,"重新执行......")

                                continue
                            print("步骤4（1/5）已完成。")
                            writelog(script_filename,script_PID,1,"步骤4（1/5）已完成。")
                            print("\n传输文件到手表里......")
                            writelog(script_filename,script_PID,1,"将文件传输进手表......")
                            waitforadbdevice(True)
                            output = runcommand("adb push %s\\current_installation.apk /sdcard/current_installation.apk"%cache_path)
                            if "error" in output:
                                writelog(script_filename,script_PID,1,"传输貌似失败了......")
                                print("传输貌似失败了......")
                                if "failed to read copy response" in output == -1:
                                    writelog(script_filename,script_PID,1,"可能是因为中途断开连接，将会通知用户。")
                                    print("可能是传输中途断开连接了......")
                                if "read from device" in output == -1:
                                    writelog(script_filename,script_PID,1,"啊？push锁没解？")
                                    print("push锁没解？不对吧，将会重试")
                                continue
                            else:
                                print("传输成功！步骤4（2/5）")
                                writelog(script_filename,script_PID,1,"传输完成！")

                            
                            writelog(script_filename,script_PID,1,"步骤4（2/5）已完成。")

                            create_install_session_tries = 0

                            while create_install_session_tries < 3:
                                writelog(script_filename,script_PID,1,"创建安装进程......")
                                print("\n创建安装进程......")

                                output = runcommand("adb shell pm install-create")
                                if not output.find("Success") == -1:
                                    writelog(script_filename,script_PID,1,"进程创建成功，获取进程编号......")
                                    print("进程创建成功，获取进程编号......")
                                    install_session_id = output.split("[")[1]
                                    install_session_id = install_session_id.split("]")[0]
                                    if install_session_id.isdigit():
                                        install_session_id = int(install_session_id)
                                        break
                                    else:
                                        create_install_session_tries += 1
                                        writelog(script_filename,script_PID,2,"进程编号读取失败......将会进行第%d/3次重试"%create_install_session_tries)
                                        print("进程编号读取失败......将会进行第%d/3次重试"%create_install_session_tries)
                                        continue

                                else:
                                    create_install_session_tries += 1
                                    writelog(script_filename,script_PID,2,"进程创建失败或者没有获取到正确的输出......将会进行第%d/3次重试"%create_install_session_tries)
                                    print("进程创建失败或者没有获取到正确的输出......将会进行第%d/3次重试"%create_install_session_tries)
                                    continue

                            if create_install_session_tries >= 3:
                                pause("获取进程ID失败......试着打开手表的串口？（按任意键继续）")
                                writelog(script_filename,script_PID,3,"进程创建失败......安装失败！")

                            print("获取到的进程ID:%d"%install_session_id)
                            writelog(script_filename,script_PID,1,"进程创建完成！")
                            print("步骤4（3/5）已完成。")
                            writelog(script_filename,script_PID,1,"步骤4（3/5）已完成。")
                            print("\n写入安装包......")
                            writelog(script_filename,script_PID,1,"写入安装包......")

                            output = runcommand("adb shell pm install-write %d com.justnothing /sdcard/current_installation.apk"%install_session_id)
                            if "No such file or directory" in output:
                                writelog(script_filename,script_PID,3,"读取和写入安装包时未找到文件......安装失败！")
                                pause("在手表内没有找到刚刚传输的文件......可能是adb push出问题了，\n传输文件到手表的那个操作的输出中可能会有问题的描述\n（按任意键继续）")
                                continue
                            elif "Failed to write" in output:
                                writelog(script_filename,script_PID,3,"读取和写入安装包时内存不足......安装失败！")
                                pause("写入失败了......是不是手表内存满了？\n（按任意键继续）")
                                continue

                            if str(output.split(" ")[2]).isdigit():
                                writelog(script_filename,script_PID,1,"完成，本次写入了%s字节。"%output.split(" ")[2])
                                print("完成，本次写入了%s字节。"%output.split(" ")[2],end="")
                                streamed_bytes = int(output.split(" ")[2])
                                if streamed_bytes in range(B_in_1KB,B_in_1KB*KB_in_1MB):
                                    print("（%sKB）"%round(streamed_bytes/B_in_1KB,2))
                                elif streamed_bytes in range(B_in_1KB*KB_in_1MB,B_in_1KB*KB_in_1MB*MB_in_1GB):
                                    print("（%sMB）"%round(streamed_bytes/B_in_1KB/KB_in_1MB,2))
                                elif streamed_bytes > B_in_1KB*KB_in_1MB/MB_in_1GB:
                                    print("（%sGB）"%round(streamed_bytes/B_in_1KB/KB_in_1MB/MB_in_1GB,2))
                                else:
                                    print()

                                if streamed_bytes < 10000:
                                    writelog(script_filename,script_PID,2,"安装包小得有点过分......可能会出现未知问题")
                                    print("这安装包有点小啊......是认真的吗？")
                            else:
                                print("没有获取到正确的写入字节数......可能出错了，但还是会继续")
                            writelog(script_filename,script_PID,1,"步骤4（4/5）已完成。")
                            print("步骤4（4/5）已完成。")
                            print("\n最后一步：确认安装")
                            writelog(script_filename,script_PID,1,"最后一步：确认安装")
                            output = runcommand("adb shell pm install-commit %s"%install_session_id,showoutput=False)
                            os.remove("cache\\current_installation.apk")
                            runcommand("adb shell rm /sdcard/current_installation.apk",showoutput=False)
                            if "Success" in output:
                                for i in range(windowcharwidth):print("-",end="")
                                print()
                                print("安装成功！".rjust(round((windowcharwidth/2)+1)," "))
                                for i in range(windowcharwidth):print("-",end="")
                                print()
                                writelog(script_filename,script_PID,1,"安装成功！")
                                root_general_install_success = True
                                print("步骤4（5/5）已完成。")
                                break

                            else:
                                for i in range(windowcharwidth):print("-",end="")
                                print()
                                print("安装失败！".rjust((round(windowcharwidth/2)+1)," "))
                                for i in range(windowcharwidth):print("-",end="")
                                writelog(script_filename,script_PID,2,"安装失败！")
                                print()
                                print("错误信息：%s"%output)
                                print("\t",end="")
                                if "INSTALL_FAILED_ALREADY_EXISTS" in output:
                                    root_general_install_tries -= 1
                                    root_general_install_success = True
                                    print("magisk已经安装，跳过。")
                                elif "INSTALL_FAILED_INVALID_APK" in output:
                                    print("这个apk文件无效......")
                                elif "INSTALL_FAILED_INSUFFICIENT_STORAGE" in output:
                                    print("手表的空间不足......试着清理手表的空间？")
                                    pause()
                                elif "INSTALL_FAILED_INVALID_URI" in output:
                                    print("安装过程中apk名无效......试着把错误信息复制给开发者？")
                                elif "INSTALL_FAILED_NO_SHARED_USER" in output:
                                    print("软件所请求的共享用户不存在......可能是手表不兼容，试着在Androidmanifest.xml里面把sharedUserId一行删掉？说不定真有用")
                                elif "INSTALL_FAILED_UPDATE_INCOMPATIBLE" in output:
                                    print("软件安装升级失败......可能是已经安装过了或者卸载了但数据没清干净并且签名对不上，将会试着试着重新卸载或者清理数据......")
                                    root_general_install_tries -= 1
                                    runcommand("adb shell pm uninstall --user 0 com.topjohnwu.magisk")
                                elif "INSTALL_FAILED_SHARED_USER_INCOMPATIBLE" in output:
                                    print("请求共享用户时签名不一致......可能是手表不兼容？\n\t还有，覆盖安装系统应用估计是行不通的")
                                elif "INSTALL_FAILED_MISSING_SHARED_LIBRARY" in output:
                                    print("设备缺少软件需要的共享库......可能是手表不兼容？	")
                                elif "INSTALL_FAILED_REPLACE_COULDNT_DELETE" in output:
                                    print("替换文件时无法删除......可能是系统出问题了，再试一次？")
                                elif "INSTALL_FAILED_DEXOPT" in output:
                                    print("dex验证失败......可能是软件有问题或者空间不够了？")
                                elif "INSTALL_FAILED_OLDER_SDK" in output:
                                    print("软件所要求的系统版本太低了......在这里装不了")
                                elif "INSTALL_FAILED_NEWER_SDK" in output:
                                    print("软件所要求的系统版本太高了......在这里装不了")
                                elif "INSTALL_PARSE_FAILED_UNEXPECTED_EXCEPTION" in output:
                                    print("解析包时遇到了未知问题......可能是软件不兼容或者你丢进来的不是个apk文件？")
                                elif "INSTALL_FAILED_CONFLICTING_PROVIDER" in output:
                                    print("这个软件里使用了设备里已经存在的内容提供器（ContentProvider），安装不了")
                                elif "INSTALL_FAILED_TEST_ONLY" in output:
                                    print("这个应用仅供测试，不用正经的install安装不了（可以试着自己用install命令,记得加-t参数）")
                                elif "INSTALL_FAILED_CPU_ABI_INCOMPATIBLE" in output:
                                    print("这个应用与CPU不兼容......安装不了（？？？）")
                                elif "INSTALL_FAILED_MISSING_FEATURE" in output:
                                    print("应用使用了设备不可用的功能......")
                                elif "INSTALL_FAILED_CONTAINER_ERROR" in output:
                                    print("文件传输（应该是）时出现了错误......可能是签名有问题，重新给安装包签名？")
                                elif "INSTALL_FAILED_INVALID_INSTALL_LOCATION" in output:
                                    print("软件不能被安装到此位置......\n\t（不对啊，为什么会出现这奇葩错误）")
                                elif "INSTALL_FAILED_MEDIA_UNAVAILABLE" in output:
                                    print("软件安装位置不可用......\n\t这又是什么新奇的错误，从没见过手表会有其他设备的）")
                                elif "INSTALL_FAILED_VERIFICATION_TIMEOUT" in output:
                                    print("验证安装包超时......")
                                elif "INSTALL_FAILED_VERIFICATION_FAILURE" in output:
                                    print("验证安装包失败......")
                                elif "INSTALL_FAILED_PACKAGE_CHANGED" in output:
                                    print("软件包被替换了......可能是软件包在安装过程中被修改了？（我也不确定）")
                                elif "INSTALL_FAILED_UID_CHANGED" in output:
                                    print("以前安装该应用时与分配的UID与本次不一致......试着清除以前安装过的残留文件？")
                                elif "INSTALL_FAILED_VERSION_DOWNGRADE" in output:
                                    print("已经安装过更高的版本了......将会尝试卸载当前的版本后重试")
                                    root_general_install_tries -= 1
                                    runcommand("adb shell pm uninstall --user 0 com.topjohnwu.magisk")
                                elif "INSTALL_FAILED_PERMISSION_MODEL_DOWNGRADE" in output:
                                    print("已安装 target SDK 支持运行时权限的同名应用，要安装的版本不支持运行时权限（网上搜的，听起来很高级）")
                                elif "INSTALL_PARSE_FAILED_NOT_APK" in output:
                                    print("这个文件不是apk......（啊？？？？）")
                                elif "INSTALL_PARSE_FAILED_BAD_MANIFEST" in output:
                                    print("无法解析软件包中的AndroidManifest.xml文件......")
                                elif "INSTALL_PARSE_FAILED_NO_CERTIFICATES" in output:
                                    print("安装包没有签名......给它签一个名？")
                                elif "INSTALL_PARSE_FAILED_INCONSISTENT_CERTIFICATES" in output:
                                    print("应用的签名与已安装过的不一致......卸载以前的版本试试？")
                                elif "INSTALL_PARSE_FAILED_CERTIFICATE_ENCODING" in output:
                                    print("Certificate（证书？）解码失败......")
                                elif "INSTALL_PARSE_FAILED_BAD_PACKAGE_NAME" in output:
                                    print("安装包中的AndroidManifest.xml里没有或者使用了无效的包名......（软件的锅）")
                                elif "INSTALL_PARSE_FAILED_BAD_SHARED_USER_ID" in output:
                                    print("安装包中的AndroidManifest.xml里指定了无效的共享用户ID......")
                                elif "INSTALL_PARSE_FAILED_MANIFEST_MALFORMED" in output:
                                    print("解析 manifest 文件时遇到结构性错误（网上搜的，也是软件的锅）")
                                elif "INSTALL_PARSE_FAILED_MANIFEST_EMPTY" in output:
                                    print("在 manifest 文件里找不到找可操作标签（instrumentation 或 application）（这也是网上搜的，也是软件的锅）")
                                elif "INSTALL_FAILED_INTERNAL_ERROR" in output:
                                    print("系统出错了......")
                                elif "INSTALL_FAILED_USER_RESTRICTED" in output:
                                    print("此用户被限制安装应用了......(?)")
                                elif "INSTALL_FAILED_DUPLICATE_PERMISSION" in output:
                                    print("应用定义的权限已经存在了......")
                                elif "INSTALL_FAILED_NO_MATCHING_ABIS" in output:
                                    print("这个软件和设备的CPU不兼容......")
                                elif "INSTALL_CANCELED_BY_USER" in output:
                                    print("安装被用户取消了......（？？？？？？）")
                                elif "INSTALL_FAILED_ACWF_INCOMPATIBLE" in output:
                                    print("应用与设备不兼容........")
                                elif "is the system running?" in output:
                                    print("设备的系统还不在运行，将会在10秒后再次重新安装......")
                                else:
                                    print("没见过的新奇错误，发给开发者看看？")

                                if "INSTALL_FAILED_ALREADY_EXISTS" in output:
                                    writelog(script_filename,script_PID,1,"magisk已经安装，跳过")
                                    break
                                elif "INSTALL_FAILED_INVALID_APK" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个apk文件无效......")
                                elif "INSTALL_FAILED_INSUFFICIENT_STORAGE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：手表的空间不足......试着清理手表的空间？")
                                elif "INSTALL_FAILED_INVALID_URI" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：安装过程中apk名无效......试着把错误信息复制给开发者？")
                                elif "INSTALL_FAILED_NO_SHARED_USER" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所请求的共享用户不存在......可能是手表不兼容，试着在Androidmanifest.xml里面把sharedUserId一行删掉？说不定真有用")
                                elif "INSTALL_FAILED_UPDATE_INCOMPATIBLE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件安装升级失败......可能是已经安装过了或者卸载了但数据没清干净并且签名对不上，将会试着重新卸载或者清理数据......")
                                    continue    
                                elif "INSTALL_FAILED_SHARED_USER_INCOMPATIBLE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：请求共享用户时签名不一致......可能是手表不兼容？\n\t还有，覆盖安装系统应用估计是行不通的")
                                elif "INSTALL_FAILED_MISSING_SHARED_LIBRARY" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：设备缺少软件需要的共享库......可能是手表不兼容？	")
                                elif "INSTALL_FAILED_REPLACE_COULDNT_DELETE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：替换文件时无法删除......可能是系统出问题了，再试一次？")
                                elif "INSTALL_FAILED_DEXOPT" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：dex验证失败......可能是软件有问题或者空间不够了？")
                                elif "INSTALL_FAILED_OLDER_SDK" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所要求的系统版本太低了......在这里装不了")
                                elif "INSTALL_FAILED_NEWER_SDK" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件所要求的系统版本太高了......在这里装不了")
                                elif "INSTALL_PARSE_FAILED_UNEXPECTED_EXCEPTION" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：解析包时遇到了未知问题......可能是软件不兼容或者你丢进来的不是个apk文件？")
                                elif "INSTALL_FAILED_CONFLICTING_PROVIDER" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个软件里使用了设备里已经存在的内容提供器（ContentProvider），安装不了")
                                elif "INSTALL_FAILED_TEST_ONLY" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个应用仅供测试，不用正经的install安装不了（可以试着自己用install命令,记得加-t参数）")
                                elif "INSTALL_FAILED_CPU_ABI_INCOMPATIBLE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个应用与CPU不兼容......安装不了")
                                elif "INSTALL_FAILED_MISSING_FEATURE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：应用使用了设备不可用的功能......")
                                elif "INSTALL_FAILED_CONTAINER_ERROR" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：文件传输（应该是）时出现了错误......可能是签名有问题，重新给安装包签名？")
                                elif "INSTALL_FAILED_INVALID_INSTALL_LOCATION" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件不能被安装到此位置......\n\t（不对啊，为什么会出现这奇葩错误）")
                                elif "INSTALL_FAILED_MEDIA_UNAVAILABLE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件安装位置不可用......\n\t这又是什么新奇的错误，从没见过手表会有其他设备的）")
                                elif "INSTALL_FAILED_VERIFICATION_TIMEOUT" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：验证安装包超时......")
                                elif "INSTALL_FAILED_VERIFICATION_FAILURE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：验证安装包失败......")
                                elif "INSTALL_FAILED_PACKAGE_CHANGED" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：软件包被替换了......可能是软件包在安装过程中被修改了？（我也不确定）")
                                elif "INSTALL_FAILED_UID_CHANGED" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：以前安装该应用时与分配的UID与本次不一致......试着清除以前安装过的残留文件？")
                                elif "INSTALL_FAILED_VERSION_DOWNGRADE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：已经安装过更高的版本，卸载并重试......")
                                    continue
                                elif "INSTALL_FAILED_PERMISSION_MODEL_DOWNGRADE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：已安装 target SDK 支持运行时权限的同名应用，要安装的版本不支持运行时权限（网上搜的，听起来很高级）")
                                elif "INSTALL_PARSE_FAILED_NOT_APK" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个文件不是apk......（啊？？？？）")
                                elif "INSTALL_PARSE_FAILED_BAD_MANIFEST" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：无法解析软件包中的AndroidManifest.xml文件......")
                                elif "INSTALL_PARSE_FAILED_NO_CERTIFICATES" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包没有签名......给它签一个名？")
                                elif "INSTALL_PARSE_FAILED_INCONSISTENT_CERTIFICATES" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：应用的签名与已安装过的不一致......卸载以前的版本试试？")
                                elif "INSTALL_PARSE_FAILED_CERTIFICATE_ENCODING" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：Certificate（证书？）解码失败......")
                                elif "INSTALL_PARSE_FAILED_BAD_PACKAGE_NAME" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包中的AndroidManifest.xml里没有或者使用了无效的包名......（软件的锅）")
                                elif "INSTALL_PARSE_FAILED_BAD_SHARED_USER_ID" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：安装包中的AndroidManifest.xml里指定了无效的共享用户ID......")
                                elif "INSTALL_PARSE_FAILED_MANIFEST_MALFORMED" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：解析 manifest 文件时遇到结构性错误（网上搜的，也是软件的锅）")
                                elif "INSTALL_PARSE_FAILED_MANIFEST_EMPTY" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：在 manifest 文件里找不到找可操作标签（instrumentation 或 application）（这也是网上搜的，也是软件的锅）")
                                elif "INSTALL_FAILED_INTERNAL_ERROR" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：系统出错了......")
                                elif "INSTALL_FAILED_USER_RESTRICTED" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：此用户被限制安装应用了......(?)")
                                elif "INSTALL_FAILED_DUPLICATE_PERMISSION" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：应用定义的权限已经存在了......")
                                elif "INSTALL_FAILED_NO_MATCHING_ABIS" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：这个软件和设备的CPU不兼容......")
                                elif "INSTALL_CANCELED_BY_USER" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：安装被用户取消了......（？？？？？？）")
                                elif "INSTALL_FAILED_ACWF_INCOMPATIBLE" in output:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：应用与设备不兼容........")
                                elif "is the system running?" in output:
                                    writelog(script_filename,script_PID,1,"系统还未运行，将会等待十秒后尝试重新安装......")
                                    root_general_install_tries -= 1
                                    time.sleep(10.0)
                                else:
                                    writelog(script_filename,script_PID,1,"错误原因和解决方案：没见过的新奇错误，发给开发者看看？")
                            print("将会重试......")
                            continue
                        
                        if not root_general_install_success or root_pm_install_success:
                            writelog(script_filename,script_PID,3,"Magisk安装失败......按任意键后返回菜单")
                            print("Magisk貌似没有安装成功......将输出发给开发者？")
                            pause()
                            break

                        print("完成！（步骤4/7）")
                        writelog(script_filename,script_PID,1,"步骤4/7已完成。")

                        print("\n设置屏幕密度为160......")
                        writelog(script_filename,script_PID,1,"设置屏幕密度为160......")
                        output = runcommand("adb shell wm density 160")
                        writelog(script_filename,script_PID,1,"将改版本号模块传输进手表......")
                        print("将改版本号模块传输进手表......")
                        while True:
                            output = runcommand("adb push module.zip /sdcard/")
                            if not "0 skipped" in output:
                                writelog(script_filename,script_PID,1,"传输失败，重试......")
                                print("传输貌似失败了......将会重试")
                                continue
                            else:
                                break
                        print("将Magisk目录传输进手表......")
                        while True:
                            output = runcommand("adb push magisk\\ /sdcard/")
                            if not "0 skipped" in output:
                                print("传输貌似失败了......将会重试")
                                writelog(script_filename,script_PID,1,"传输失败，重试......")
                                continue
                            else:
                                break
                        print("完成！（步骤5/7）\n")
                        writelog(script_filename,script_PID,1,"步骤5/7已完成。")
                        writelog(script_filename,script_PID,1,"请求用户操作......")
                        print("""在进行接下来的操作以前，需要你帮忙操作一下
    打开magisk，点击右上角的的三个点，点击设置
    往下翻，找到自动响应，设置为允许后把手表连接到电脑按任意键继续""")
                        pause(False)
                        print("重置分辨率......")
                        writelog(script_filename,script_PID,1,"重置分辨率......")
                        output = runcommand("adb shell wm density reset")
                        print("修补Magisk目录......")
                        writelog(script_filename,script_PID,1,"修补Magisk目录......")
                        while True:
                            output = runcommand("adb shell su -c cp -R /sdcard/magisk /data/adb/")
                            writelog(script_filename,script_PID,0,"复制/sdcard/magisk到/data/adb/......")
                            if not "Permission denied" in output:
                                pass
                            else:
                                writelog(script_filename,script_PID,2,"访问被拒绝......请求用户允许")
                                print("你没有设置成功......如果已经设置了，点击在magisk的底边栏的盾牌按钮允许Shell使用超级用户权限就行")
                                pause()
                                continue
                            writelog(script_filename,script_PID,0,"设置/data/adb/magisk/和其所有文件权限为744（rwxr--r--）......")
                            runcommand("adb shell su -c chmod 744 -R /data/adb/magisk/")
                            runcommand("adb shell su -c chmod 744 -R /data/adb/magisk/*")
                            writelog(script_filename,script_PID,0,"移除原来的/data/adb/......")
                            runcommand("adb shell su -c rm /sdcard/magisk/*")
                            break
                        writelog(script_filename,script_PID,1,"重启设备......")
                        print("重启设备......")
                        runcommand("adb reboot")
                        print("完成！（步骤6/7）")
                        writelog(script_filename,script_PID,1,"步骤6/7已完成。")
                        time.sleep(2.0)
                        writelog(script_filename,script_PID,1,"等待设备重启完毕（60秒）......")
                        print("\n等待设备重启完毕（60秒）......")
                        os.system("timeout 60")
                        print("安装改版本号模块......")
                        writelog(script_filename,script_PID,1,"安装改版本号模块......")
                        root_install_module_tries = 0
                        root_install_module_success = False
                        while root_install_module_tries < 3:
                            root_install_module_tries += 1
                            print("\n进行%d/3次尝试......"%root_install_module_tries)
                            writelog(script_filename,script_PID,1,"进行%d/3次尝试......"%root_install_module_tries)
                            print("--------------------输出--------------------")
                            output = runcommand("adb shell su -c magisk --install-module /sdcard/module.zip")
                            print("--------------------------------------------")
                            if "Done" in output:
                                print("安装成功！")
                                writelog(script_filename,script_PID,1,"安装成功！")
                                root_install_module_success = True
                                break
                            else:
                                writelog(script_filename,script_PID,2,"安装失败......将会重试")
                                print("安装失败......将会重试")
                        
                        if not root_install_module_success:
                            writelog(script_filename,script_PID,3,"在安装改版本号模块时失败......")
                            print("在安装改版本号模块时失败......把输出发给开发者？")
                            pause()
                            break
                        print("重启设备......")
                        writelog(script_filename,script_PID,1,"重启设备......")
                        runcommand("adb reboot")

                        print("完成！（步骤7/7）")
                        writelog(script_filename,script_PID,1,"步骤7/7已完成。")
                        writelog(script_filename,script_PID,1,"全部执行完成，将会在按任意键后返回菜单......")
                        pause("\n全部执行完成！（按任意键返回菜单）")
                        break
                elif inputmsg == "3":
                    pause("还暂未开放......等到我真正会刷机之后再说吧（按任意键返回菜单）")
                    continue

                else:
                    pause("你貌似输错了......按任意键返回菜单")
                    continue



                


        elif inputmsg == "5":
            pause("还暂未完工......再等等？（按任意键返回菜单）")
            continue
        
        elif inputmsg == "6":
            pause("还暂未完工......再等等？（按任意键返回菜单）")
            continue
        
        elif inputmsg == "7":
            pause("还暂未完工......再等等？（按任意键返回菜单）")
            continue
        
        elif inputmsg == "8":
            writelog(script_filename,script_PID,1,"但是我没做功能8")
            print("不错的想法，但我还没打算做功能8（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "0116":
            writelog(script_filename,script_PID,1,"十三怀旧的生日！")
            print("十三怀旧的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "116":
            writelog(script_filename,script_PID,1,"十三怀旧的生日！")
            print("十三怀旧的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "0818":
            writelog(script_filename,script_PID,1,"SB1.0的生日！")
            print("SB1.0的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "818":
            writelog(script_filename,script_PID,1,"SB1.0的生日！")
            print("SB1.0的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "0911":
            writelog(script_filename,script_PID,1,"真的啥也不是啊的生日！")
            print("真的啥也不是啊的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "911":
            writelog(script_filename,script_PID,1,"真的啥也不是啊的生日！")
            print("真的啥也不是啊的生日欸（按任意键返回菜单）")
            pause(False)
        
        elif inputmsg == "114":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
                    
        elif inputmsg == "1145":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
            
        
        elif inputmsg == "11451":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
            
        
        elif inputmsg == "114514":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
            
        
        elif inputmsg == "1919810":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
            
        
        elif inputmsg == "1145141919810":
            writelog(script_filename,script_PID,1,"恶臭的数字")
            print("恶臭的数字（按任意键返回菜单）")
            pause(False)
            
        
        elif inputmsg == "15074880378":
            writelog(script_filename,script_PID,1,"坤哥的电话！")
            print("LL坤Gie的电话（按任意键返回菜单）")
            pause(False)
            
        elif inputmsg.upper() == "TODAY":
            writelog(script_filename,script_PID,1,"展示今天的日期")
            print("今天是%d月%d日，"%(localtime.tm_mon,localtime.tm_mday),end="")
            if (localtime.tm_mon,localtime.tm_mday) == (1,16):
                writelog(script_filename,script_PID,1,"今天是十三怀旧的生日！")
                print("是十三怀旧的生日！",end="")
            elif (localtime.tm_mon,localtime.tm_mday) == (8,18):
                writelog(script_filename,script_PID,1,"今天是SB1.0的生日！")
                print("是SB1.0的生日！",end="")
            elif (localtime.tm_mon,localtime.tm_mday) == (9,11):
                writelog(script_filename,script_PID,1,"今天是真的啥也不是啊的生日！")
                print("是真的啥也不是啊的生日！",end="")
            else:
                writelog(script_filename,script_PID,1,"今天一如既往地美好？")
                print("祝你今天过得开心！",end="")
            
            pause(True)
            
        
        elif inputmsg.upper() == "WJJ":
            print("我们亲爱的语文老师（按任意键爆炸）")
            if noflashlight == False: print("将会有费眼睛的闪光，建议按按键之后立刻背过身去（bushi)")
            pause(showtext=False)
            writelog(script_filename,script_PID,4,"由于某种不可抗因素（亲爱的王老师），程序爆炸了......")
            print("你停下来看到了这段文字，这使我充满了决心")
            for i in range(50):
                if noflashlight == False:subp.run("color %s"%randomstringgenerator(strlen=2),shell=True)
                print(randomstringgenerator(strlen=windowcharwidth))
            exit(11451)
                
        else:
                input_error_times += 1
                writelog(script_filename,script_PID,1,"用户输入错误，将输入错误的次数+1（当前为%d）"%input_error_times)
                if input_error_times <= 20:
                    print("你貌似输错了......按任意键返回菜单")
                else:
                    print("你没事吧......你已经连续输错%d次了"%(input_error_times))
                pause(showtext=False)
                continue
            
        input_error_times = 0  
        writelog(script_filename,script_PID,1,"将输入错误的次数重置为0")
    


    print("你是怎么跳出一个while True循环的？？？？？？？\n接下来是我用来测试脚本的测试区，你看看就好")
    pause(True)  
    # 测试区
    print("测试：发出声音")
    playbeepsound(4,0,250)
    playbeepsound(4,0,250)
    playbeepsound(4,7,250)
    playbeepsound(4,7,250)
    playbeepsound(4,9,250)
    playbeepsound(4,9,250)
    playbeepsound(4,7,500)
    playbeepsound(4,5,250)
    playbeepsound(4,5,250)
    playbeepsound(4,4,250)
    playbeepsound(4,4,250)
    playbeepsound(4,2,250)
    playbeepsound(4,2,250)
    playbeepsound(4,0,500)
    os.system("pause")
    print("测试：执行速度")
    execspeedtest(200,True)
    os.system("pause")
    print("测试：写入速度")
    writespeedtest(200,True)
    os.system("pause")
    print("就这些了，我不打扰，我走了")
    os.system("pause")
    
# 这里啥也不是（不是我的名字），上面有一个while True循环，别看我了，看上面