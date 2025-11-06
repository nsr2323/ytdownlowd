#!/bin/bash
# * Git Bash 專用的 YouTube 下載腳本
# * 使用方式: ./download_youtube.sh <YouTube網址>
# * 範例: ./download_youtube.sh "https://www.youtube.com/watch?v=YdKRpTCqwyQ&t=5s"

# * 檢查是否提供了網址參數
if [ -z "$1" ]; then
    echo "錯誤: 請提供 YouTube 影片網址"
    echo "使用方式: $0 <YouTube網址>"
    echo "範例: $0 \"https://www.youtube.com/watch?v=VIDEO_ID\""
    exit 1
fi

# * 檢查 yt-dlp.exe 是否存在
if [ ! -f "yt-dlp.exe" ]; then
    echo "錯誤: 找不到 yt-dlp.exe"
    echo ""
    echo "請先下載 yt-dlp.exe 並放到此資料夾中："
    echo "https://github.com/yt-dlp/yt-dlp/releases/latest"
    echo ""
    echo "下載後，將 yt-dlp.exe 放到以下位置："
    echo "$(pwd)"
    exit 1
fi

# * 下載 1080p 影片（包含聲音）
# * 優先選擇已經合併好的格式（best[height<=1080]），如果沒有則下載分離的影片+音訊並合併
# * --merge-output-format mp4 將影片和音訊合併為 MP4 格式
# * --postprocessor-args "ffmpeg:-c copy" 使用 ffmpeg 複製流而不重新編碼（更快）
echo "正在下載影片: $1"
echo "解析度: 1080p（包含聲音）"
echo ""

./yt-dlp.exe -f "best[height<=1080]/bestvideo[height<=1080]+bestaudio/best[height<=1080]" --merge-output-format mp4 --postprocessor-args "ffmpeg:-c copy" "$1"

if [ $? -eq 0 ]; then
    echo ""
    echo "下載完成！"
    echo "影片已儲存在: $(pwd)"
else
    echo ""
    echo "下載失敗，請檢查："
    echo "1. 網址是否正確"
    echo "2. 網路連線是否正常"
    echo "3. yt-dlp.exe 是否為最新版本"
fi

