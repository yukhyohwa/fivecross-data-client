@echo off
setlocal
:: run_scheduled_tasks.bat
:: 用于 Windows 计划任务的启动脚本

cd /d "%~dp0.."

if not exist ".venv\Scripts\python.exe" (
    echo Run scripts\setup_env.bat to prepare the Python 3.13 environment.
    exit /b 1
)

set PYTHONIOENCODING=utf-8
echo [%date% %time%] Starting scheduled data tasks...

:: 运行主程序加载定时任务 JSON
:: 注意：main.py 现在会自动根据文件名在 tasks/configs 下搜索
".venv\Scripts\python.exe" main.py fetch --task scheduled_multi_tasks.json
if errorlevel 1 exit /b %errorlevel%

echo [%date% %time%] Tasks completed.
