========================================
YouTube 影片下載工具 - 使用說明
========================================

【免安裝方式 - 推薦】

方法一：使用 yt-dlp（功能最強大）
------------------------------------
1. 下載 yt-dlp.exe：
   - 前往：https://github.com/yt-dlp/yt-dlp/releases/latest
   - 下載 yt-dlp.exe（單一執行檔，免安裝）
   - 將 yt-dlp.exe 放到此資料夾中

2. 使用方式：
   - 方法 A：直接使用批次檔
     * 將 download_youtube.bat 拖到命令提示字元視窗
     * 在後面加上 YouTube 網址，例如：
       download_youtube.bat https://www.youtube.com/watch?v=VIDEO_ID

   - 方法 B：直接使用命令列
     * 開啟命令提示字元（cmd）
     * 切換到此資料夾：cd /d "資料夾路徑"
     * 執行：yt-dlp.exe -f "bestvideo[height<=1080]+bestaudio/best[height<=1080]" --merge-output-format mp4 "影片網址"

3. 下載的影片會儲存在當前資料夾中


方法二：使用線上工具（最簡單）
------------------------------------
1. YT5s：https://yt5s.com/
   - 貼上 YouTube 網址
   - 選擇 1080p 格式
   - 點擊下載

2. RipYoutube：https://ripyoutube.com/
   - 貼上 YouTube 網址
   - 選擇 1080p 格式
   - 點擊下載


【注意事項】
------------------------------------
- 下載的影片僅供個人學習或備份使用
- 請遵守版權法規和 YouTube 服務條款
- 如果 yt-dlp.exe 無法執行，可能需要安裝 Microsoft Visual C++ Redistributable


【常見問題】
------------------------------------
Q: 下載失敗怎麼辦？
A: 請檢查：
   1. 網路連線是否正常
   2. YouTube 網址是否正確
   3. yt-dlp.exe 是否為最新版本（可重新下載）

Q: 如何下載其他解析度？
A: 修改批次檔中的 height<=1080 為其他數值，例如：
   - height<=720  (720p)
   - height<=2160 (4K)

Q: 如何只下載音訊？
A: 使用命令：yt-dlp.exe -f "bestaudio" -x --audio-format mp3 "影片網址"

