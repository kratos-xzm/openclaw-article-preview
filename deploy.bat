@echo off
chcp 65001 >nul
echo ============================================
echo   OpenClaw Article - GitHub Pages Deployer
echo ============================================
echo.

set REPO_NAME=openclaw-article-preview
set GITHUB_USER=xiangzm

echo 正在检查 Git 配置...
git config --global user.name >nul 2>&1
if errorlevel 1 (
    echo 错误：Git 未配置用户名
    exit /b 1
)

echo.
echo 请确保您已完成以下步骤：
echo 1. 访问 https://github.com/new 创建仓库：%REPO_NAME%
echo 2. 仓库设为 Public
echo.
pause

echo.
echo 添加远程仓库...
git remote add origin https://github.com/%GITHUB_USER%/%REPO_NAME%.git 2>nul
if errorlevel 1 (
    echo 远程仓库已存在，继续...
)

echo 切换分支为 main...
git branch -M main

echo 推送到 GitHub...
git push -u origin main

if errorlevel 1 (
    echo.
    echo 推送失败，请检查：
    echo - 是否已登录 GitHub
    echo - 仓库 %REPO_NAME% 是否已创建
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   推送成功！
echo ============================================
echo.
echo 请在 GitHub 上启用 Pages：
echo 1. 访问：https://github.com/%GITHUB_USER%/%REPO_NAME%/settings/pages
echo 2. Source 选择 Deploy from a branch
echo 3. Branch 选择 main
echo 4. 点击 Save
echo.
echo 预览链接：https://%GITHUB_USER%.github.io/%REPO_NAME%/
echo.
pause
