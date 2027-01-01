@echo off
chcp 65001
echo =====================================
echo          Hexo 一键部署发布
echo =====================================
echo.
hexo clean && hexo g && hexo d
echo.
echo ✅ 网站已推送至 GitHub Pages
pause
