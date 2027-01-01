@echo off
chcp 65001
echo =====================================
echo          Hexo 源码一键备份
echo =====================================
echo.

:: 切换到脚本所在目录
cd /d "%~dp0"

:: 先检查是否在 source 分支
for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD') do set BRANCH=%%b
if not "%BRANCH%"=="source" (
    echo 【警告】当前不在 source 分支！
    echo 按任意键退出
    pause
    exit /b
)

git add .
echo.
set /p msg=请输入本次备份备注：
git commit -m "%msg%"
echo.
git push
echo.
echo ✅ 源码备份完成！
pause
