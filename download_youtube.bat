@echo off
chcp 65001 >nul 2>&1
setlocal enabledelayedexpansion
REM * 下載 YouTube 影片的批次檔
REM * 使用方式: download_youtube.bat <YouTube網址>
REM * 範例: download_youtube.bat https://www.youtube.com/watch?v=VIDEO_ID

REM * 設定 yt-dlp.exe 的路徑（請根據實際位置修改）
set YT_DLP_PATH=yt-dlp.exe

REM * 檢查 yt-dlp.exe 是否存在
if not exist "%YT_DLP_PATH%" (
    echo 錯誤: 找不到 %YT_DLP_PATH%
    echo.
    echo 請先下載 yt-dlp.exe 並放到此資料夾中：
    echo https://github.com/yt-dlp/yt-dlp/releases/latest
    echo.
    echo 下載後，將 yt-dlp.exe 放到以下位置：
    echo %~dp0
    pause
    exit /b 1
)

REM * 檢查是否提供了網址參數
if "%~1"=="" (
    echo ========================================
    echo YouTube 影片下載工具
    echo ========================================
    echo.
    echo 請輸入 YouTube 影片網址：
    set /p VIDEO_URL="網址: "
    echo.
    if "!VIDEO_URL!"=="" (
        echo 錯誤: 未輸入網址，程式結束
        pause
        exit /b 1
    )
) else (
    REM * 組合所有參數（處理包含 & 和 = 符號的 URL）
    REM * 使用 %* 獲取所有參數，避免 Git Bash 參數解析問題
    set "VIDEO_URL=%*"
)

REM * 下載 1080p 影片（包含聲音）
REM * 優先選擇已經合併好的格式（best[height<=1080]），如果沒有則下載分離的影片+音訊並合併
REM * --merge-output-format mp4 將影片和音訊合併為 MP4 格式
REM * --postprocessor-args "ffmpeg:-c copy" 使用 ffmpeg 複製流而不重新編碼（更快）
echo 正在下載影片: !VIDEO_URL!
echo 解析度: 1080p（包含聲音）
echo.

"%YT_DLP_PATH%" -f "best[height<=1080]/bestvideo[height<=1080]+bestaudio/best[height<=1080]" --merge-output-format mp4 --postprocessor-args "ffmpeg:-c copy" "!VIDEO_URL!"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo 下載完成！
) else (
    echo.
    echo 下載失敗，請檢查：
    echo 1. 網址是否正確
    echo 2. 網路連線是否正常
    echo 3. yt-dlp.exe 是否為最新版本
)

pause

