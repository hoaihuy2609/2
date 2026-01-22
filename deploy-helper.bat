@echo off
echo ========================================
echo    SCRIPT HO TRO DEPLOY LEN GITHUB
echo ========================================
echo.

REM Kiem tra xem da o dung thu muc chua
if not exist "package.json" (
    echo [LOI] Ban chua o dung thu muc du an!
    echo Hay chay script nay trong thu muc du an.
    pause
    exit /b 1
)

echo [1/6] Kiem tra Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo [LOI] Git chua duoc cai dat!
    echo Hay tai Git tai: https://git-scm.com/download/win
    pause
    exit /b 1
)
echo [OK] Git da duoc cai dat

echo.
echo [2/6] Khoi tao Git repository...
git init
if errorlevel 1 (
    echo [LOI] Khong the khoi tao Git repository
    pause
    exit /b 1
)
echo [OK] Da khoi tao Git repository

echo.
echo [3/6] Them tat ca files...
git add .
if errorlevel 1 (
    echo [LOI] Khong the them files
    pause
    exit /b 1
)
echo [OK] Da them tat ca files

echo.
echo [4/6] Commit files...
git commit -m "Initial commit - Thi nghiem vat ly"
if errorlevel 1 (
    echo [LOI] Khong the commit
    pause
    exit /b 1
)
echo [OK] Da commit thanh cong

echo.
echo ========================================
echo    CAC BUOC TIEP THEO
echo ========================================
echo.
echo Ban can thuc hien 2 lenh sau:
echo.
echo 1. Ket noi voi GitHub repository:
echo    git remote add origin https://github.com/TEN_CUA_BAN/TEN_REPOSITORY.git
echo.
echo    Thay TEN_CUA_BAN va TEN_REPOSITORY bang thong tin cua ban!
echo.
echo 2. Dua code len GitHub:
echo    git branch -M main
echo    git push -u origin main
echo.
echo ========================================
echo Xem huong dan chi tiet trong file:
echo huong-dan-thuc-hanh.md
echo ========================================
echo.
pause
