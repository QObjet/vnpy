@echo off
chcp 65001 > nul

:: ----------------------------------------------------
:: 1. 定义变量
:: ----------------------------------------------------
set ENV_NAME=vnenv
set PYTHON_SCRIPT=examples\veighna_trader\run.py
set SCRIPT_DIR=%~dp0

:: ----------------------------------------------------
:: 2. 激活虚拟环境
:: ----------------------------------------------------
echo 正在激活虚拟环境: %ENV_NAME%...
call "%SCRIPT_DIR%%ENV_NAME%\Scripts\activate.bat"

:: 检查激活是否成功
if exist "%SCRIPT_DIR%%ENV_NAME%\Scripts\python.exe" (
    echo 虚拟环境激活成功。

    :: ----------------------------------------------------
    :: 3. 运行 Python 脚本
    :: ----------------------------------------------------
    echo 正在运行 Python 脚本: %PYTHON_SCRIPT%
    
    :: 使用激活环境中的 python.exe 执行脚本
    python "%SCRIPT_DIR%%PYTHON_SCRIPT%"

    :: 检查 Python 脚本的退出代码
    if errorlevel 1 (
        echo.
        echo ⚠️ 脚本运行失败，错误代码 %errorlevel%。
    ) else (
        echo.
        echo ✅ 脚本运行完成。
    )

) else (
    echo.
    echo ❌ 错误：找不到虚拟环境路径。请确保 %ENV_NAME% 文件夹存在。
)

echo.
pause