@echo off
chcp 65001 >nul 2>&1
REM * 合併已下載的影片和音訊檔案
REM * 使用方式: merge_video_audio.bat <影片檔> <音訊檔> [輸出檔名]

REM * 檢查 ffmpeg.exe 是否存在
if not exist "ffmpeg.exe" (
    echo 錯誤: 找不到 ffmpeg.exe
    echo 請確保 ffmpeg.exe 在此資料夾中
    pause
    exit /b 1
)

REM * 檢查參數
if "%~1"=="" (
    echo 錯誤: 請提供影片檔案路徑
    echo 使用方式: %~nx0 ^<影片檔^> ^<音訊檔^> [輸出檔名]
    pause
    exit /b 1
)

if "%~2"=="" (
    echo 錯誤: 請提供音訊檔案路徑
    echo 使用方式: %~nx0 ^<影片檔^> ^<音訊檔^> [輸出檔名]
    pause
    exit /b 1
)

REM * 設定輸出檔名
if "%~3"=="" (
    set "OUTPUT_FILE=%~n1_merged.mp4"
) else (
    set "OUTPUT_FILE=%~3"
)

echo 正在合併影片和音訊...
echo 影片檔: %~1
echo 音訊檔: %~2
echo 輸出檔: %OUTPUT_FILE%
echo.

ffmpeg.exe -i "%~1" -i "%~2" -c copy -map 0:v:0 -map 1:a:0 "%OUTPUT_FILE%"

if %ERRORLEVEL% EQU 0 (
    echo.
    echo 合併完成！輸出檔案: %OUTPUT_FILE%
) else (
    echo.
    echo 合併失敗！
)

pause

