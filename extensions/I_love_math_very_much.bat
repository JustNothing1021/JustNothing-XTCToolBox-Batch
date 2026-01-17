@echo off
setlocal enabledelayedexpansion
title 真的啥也不是啊的工具箱-拓展：每日一算
:start
cls
echo --------------------智障计算小测试 v1.0.1--------------------
set /a opreation_format=!random!%%6+1
echo.
echo 如果算出小数了舍去小数就行（整个式子算完了再舍去）
echo.	
echo 运算难度（格式）：!opreation_format!
echo.
if "!opreation_format!"=="1" (
	echo 类型：加数小于等于10000的加法
	set /a add_num1=!random!%%10000+1
	set /a add_num2=!random!%%10000+1
	set opreation=!add_num1!+!add_num2!
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)

if "!opreation_format!"=="2" (
	echo 类型：差值小于等于10000的减法
	set /a min_num1=!random!%%10000+1
	set /a min_num2=!random!%%10000+1
	set /a min_num3=!min_num1!+!min_num2!
	set opreation=!min_num3!-!min_num2!
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)


if "!opreation_format!"=="3" (
	echo 类型：乘积小于等于10000的乘法
	set /a tim_num1=!random!%%100+1
	set /a tim_num2=!random!%%100+1
	set opreation=!tim_num1!*!tim_num2!
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)

if "!opreation_format!"=="4" (
	echo 类型：被除数小于等于10000的除法
	set /a div_num1=!random!%%100+1
	set /a div_num2=!random!%%100+1
	set /a div_num3=!div_num1!*!div_num2!
	set opreation=!div_num3!/!div_num2!
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)

if "!opreation_format!"=="5" (
	echo 类型：单项式不超过5000的混合加减运算
	set /a mix_num1=!random!%%5000+1
	set /a mix_num2=!random!%%5000+1
	set /a mix_num3=!random!%%5000+1
	set /a mix_num4=!random!%%5000+1
	set /a random_choose=!random!%%3+1
	if "!random_choose!"=="1" (
		set opreation=!mix_num1!+!mix_num2!-!mix_num3!+!mix_num4!
	)
	if "!random_choose!"=="2" (
		set opreation=!mix_num1!-!mix_num2!+!mix_num3!-!mix_num4!
	)
	if "!random_choose!"=="3" (
		set opreation=!mix_num1!-!mix_num2!-!mix_num3!-!mix_num4!
	)
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)

if "!opreation_format!"=="6" (
	echo 类型：因数和被除数不超过1000000的混合乘除运算
	set /a mix_tim_num1=!random!%%100+1
	set /a mix_tim_num2=!random!%%100+1
	set /a mix_tim_num3=!random!%%100+1
	set /a mix_tim_num4=!random!%%100+1
	set /a mix_div_num1=!random!%%100+1
	set /a mix_div1_result=!random!%%100+1
	set /a mix_div_num2=!mix_div_num1!*!mix_div1_result!
	set /a mix_div_num3=!random!%%100+1
	set /a mix_div2_result=!random!%%100+1
	set /a mix_div_num4=!mix_div_num3!*!mix_div2_result!
	set /a mix_div3_result=!random!%%100+1
	set /a mix_div_num5=!mix_div_num1!*!mix_div_num3!*!mix_div3_result!
	set /a random_choose=!random!%%5+1
	if "!random_choose!"=="1" (
		set opreation=!mix_tim_num1!*!mix_tim_num2!*!mix_div_num2!/!mix_tim_num1!
	)
	if "!random_choose!"=="2" (
		set opreation=!mix_div_num2!/!mix_div_num1!*!mix_div_num4!/!mix_div_num3!
	)
	if "!random_choose!"=="3" (
		set opreation=!mix_tim_num1!*!mix_tim_num2!*!mix_tim_num3!*!mix_tim_num4!
	)
	if "!random_choose!"=="4" (
		set opreation=!mix_div_num5!/!mix_div_num1!/!mix_div_num3!
	)
	if "!random_choose!"=="5" (
		set opreation=!mix_tim_num3!*!mix_tim_num4!*!mix_div_num5!/!mix_div_num1!/!mix_div_num3!
	)
	set /a opreation_result=!opreation!
	echo.
	echo 题目：!opreation!=?
	echo.
	set /p awnser=你的答案：
	echo.
	if "!awnser!"=="!opreation_result!" (
		echo 你答对了！
	) else (
		echo 貌似不对。。正确答案是!opreation_result!
	)
)
echo.
echo （按任意键继续）
pause > nul
goto start
