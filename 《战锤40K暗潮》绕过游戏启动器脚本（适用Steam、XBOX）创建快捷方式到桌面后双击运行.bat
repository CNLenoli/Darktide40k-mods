REM 由 xsSplater 在 GPL 3.0 许可证下制作。
@echo off
setlocal enableextensions enabledelayedexpansion
1>nul chcp 65001

title "战锤40K暗潮启动器绕过工具"
mode con cols=100 lines=30

set SteamAppId=1361210

REM 获取脚本所在文件夹的绝对路径
set "game_root=%~dp0"
set "game_root=%game_root:~0,-1%"

REM 检查脚本位置是否正确
for %%A in ("%game_root%") do set "parent_folder=%%~nxA"

if /i "!parent_folder!"=="content" (
	echo 错误：脚本不能在 'Content' 文件夹中！
	echo 请将其放置在游戏根目录下（例如 Warhammer 40,000 DARKTIDE）
	pause
	exit /b 1
)

REM 检查安装的游戏版本
if exist "content\" (
	set Version=Xbox
	echo 检测到 XBOX 版本
) else if exist "binaries\" (
	set Version=Steam
	echo 检测到 STEAM 版本
) else (
	echo 错误：未找到 'Content'（Xbox）或 'binaries'（Steam）文件夹！
	echo 请将此批处理文件移动到游戏文件夹根目录下。通常是 "Warhammer 40,000 DARKTIDE"
	pause
	exit /b 1
)

:check_running
REM 检查游戏是否已在运行
tasklist /FI "IMAGENAME eq Darktide.exe" 2>NUL | find /I "Darktide.exe" >NUL
if %errorlevel% equ 0 (
	echo 游戏已在运行！退出中...
	timeout /t 1 >nul
	exit
)

if "!Version!"=="Steam" (
	REM 检查Steam是否在运行
	tasklist /FI "IMAGENAME eq steam.exe" 2>NUL | find /I "steam.exe" >NUL
	if errorlevel 1 (
		echo Steam未运行。请在启动游戏前先启动Steam！
		pause
		exit /b 1
	)
	
	echo 正在启动Steam版本...
	set "exe_path=%game_root%\binaries\Darktide.exe"
	if exist "!exe_path!" (
		start "" /wait "!exe_path!" --bundle-dir ../bundle --ini settings --backend-auth-service-url https://bsp-auth-prod.atoma.cloud --backend-title-service-url https://bsp-td-prod.atoma.cloud --lua-heap-mb-size 2048
	) else (
		echo 错误：未找到文件 - !exe_path!
		pause
		exit /b 1
	)
) else if "!Version!"=="Xbox" (
	echo 正在启动Xbox版本...
	set "exe_path=%game_root%\content\binaries\Darktide.exe"
	if exist "!exe_path!" (
		start "" /wait "!exe_path!" --bundle-dir ../bundle --ini settings --backend-auth-service-url https://bsp-auth-prod.atoma.cloud --backend-title-service-url https://bsp-td-prod.atoma.cloud --lua-heap-mb-size 2048
	) else (
		echo 错误：未找到文件 - !exe_path!
		pause
		exit /b 1
	)
)

echo 游戏已关闭。此窗口将在2秒后关闭...
timeout /t 2 >nul
exit