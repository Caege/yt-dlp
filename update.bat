@echo off
title Updating custom yt-dlp...

echo.
echo ===== Activate venv =====
call venv\Scripts\activate

echo.
echo ===== Fetch upstream =====
git fetch upstream

echo.
echo ===== Rebase onto latest nightly =====
git checkout mypatch
git rebase upstream/master

if errorlevel 1 (
echo.
echo !!! REBASE STOPPED - FIX CONFLICTS THEN RUN:
echo git rebase --continue
pause
exit /b
)

echo.
echo ===== Relink editable install =====
pip install -e . --upgrade

echo.
echo ===== Build exe =====
pyinstaller yt_dlp/__main__.py --onefile -n yt-dlp --collect-data certifi

echo.
echo ===== Done =====
echo EXE is in: dist\yt-dlp.exe
pause
