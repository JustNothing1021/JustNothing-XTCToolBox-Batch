PowerShell -Command "& {get-content cache\command_output.txt -encoding UTF8 | set-content cache\command_output_encoded.txt -encoding Unicode}"
del cache\command_output.txt
ren cache\command_output_encoded.txt command_output.txt
pause
