@echo off
chcp 936 >nul
echo 正在清理计分板与战斗统计历史记录文件夹...

set "FOLDER1=%USERPROFILE%\AppData\Roaming\Fatshark\Darktide\scoreboard_history"
set "FOLDER2=%USERPROFILE%\AppData\Roaming\Fatshark\Darktide\combat_stats_history"

echo 清理第一个文件夹
if exist "%FOLDER1%" (
    del /f /q "%FOLDER1%\*" >nul 2>&1
    for /d %%D in ("%FOLDER1%\*") do rd /s /q "%%D" >nul 2>&1
    echo 已清理
) else (
    echo 文件夹不存在，跳过
)

echo 清理第二个文件夹
if exist "%FOLDER2%" (
    del /f /q "%FOLDER2%\*" >nul 2>&1
    for /d %%D in ("%FOLDER2%\*") do rd /s /q "%%D" >nul 2>&1
    echo 已清理
) else (
    echo 文件夹不存在，跳过
)

echo 清理完成！
pause