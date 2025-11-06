# YouTube 影片下載工具

一個簡單易用的 YouTube 影片下載工具，支援 Windows 系統，免安裝即可使用。

## ✨ 功能特色

- 🎥 下載 YouTube 影片（最高 1080p）
- 🔊 自動合併影片和音訊
- 🚀 免安裝，單一執行檔
- 💻 支援 Windows CMD 和 Git Bash
- 📝 簡單易用的批次檔介面

## 📋 系統需求

- Windows 作業系統
- 網路連線

## 🚀 快速開始

### 步驟 1：下載必要檔案

1. **下載 yt-dlp.exe**
   - 前往：https://github.com/yt-dlp/yt-dlp/releases/latest
   - 下載 `yt-dlp.exe`（單一執行檔，免安裝）
   - 將 `yt-dlp.exe` 放到此專案資料夾中

2. **下載 ffmpeg.exe（可選，用於合併影片和音訊）**
   - 前往：https://www.gyan.dev/ffmpeg/builds/
   - 下載並解壓縮，將 `ffmpeg.exe` 放到此專案資料夾中
   - 注意：如果 yt-dlp 可以自動合併，可能不需要單獨下載

### 步驟 2：使用工具

#### 方法一：雙擊批次檔（最簡單）⭐

1. 雙擊 `download_youtube.bat`
2. 在彈出的視窗中輸入 YouTube 影片網址
3. 按 Enter 開始下載
4. 等待下載完成，影片會儲存在當前資料夾

#### 方法二：命令列方式

1. 開啟命令提示字元（CMD）
2. 切換到此資料夾：
   ```cmd
   cd /d "資料夾路徑"
   ```
3. 執行下載命令：
   ```cmd
   download_youtube.bat https://www.youtube.com/watch?v=VIDEO_ID
   ```

#### 方法三：Git Bash

1. 在 Git Bash 中執行（記得用引號包裹 URL）：
   ```bash
   ./download_youtube.sh "https://www.youtube.com/watch?v=VIDEO_ID"
   ```

## 📁 檔案說明

- `download_youtube.bat` - Windows 批次檔（主要下載工具）
- `download_youtube.sh` - Git Bash 腳本
- `merge_video_audio.bat` - 合併影片和音訊的工具
- `README.txt` - 詳細使用說明（繁體中文）
- `下載說明.txt` - 快速開始指南（繁體中文）
- `使用說明_GitBash.txt` - Git Bash 使用說明（繁體中文）
- `隱私與安全說明.txt` - 隱私與安全相關說明（繁體中文）

## ⚙️ 進階使用

### 下載其他解析度

編輯 `download_youtube.bat`，修改 `height<=1080` 為其他數值：
- `height<=720` - 720p
- `height<=2160` - 4K

### 只下載音訊

使用命令：
```cmd
yt-dlp.exe -f "bestaudio" -x --audio-format mp3 "影片網址"
```

### 合併已下載的影片和音訊

使用 `merge_video_audio.bat`：
```cmd
merge_video_audio.bat 影片檔.mp4 音訊檔.m4a [輸出檔名.mp4]
```

## ⚠️ 注意事項

- 下載的影片僅供個人學習或備份使用
- 請遵守版權法規和 YouTube 服務條款
- 如果 `yt-dlp.exe` 無法執行，可能需要安裝 [Microsoft Visual C++ Redistributable](https://aka.ms/vs/17/release/vc_redist.x64.exe)

## ❓ 常見問題

**Q: 下載失敗怎麼辦？**  
A: 請檢查：
1. 網路連線是否正常
2. YouTube 網址是否正確
3. `yt-dlp.exe` 是否為最新版本（可重新下載）

**Q: 如何更新 yt-dlp？**  
A: 前往 https://github.com/yt-dlp/yt-dlp/releases/latest 下載最新版本的 `yt-dlp.exe` 並替換舊檔案。

**Q: 支援哪些影片格式？**  
A: 預設下載為 MP4 格式，支援 1080p 解析度。

## 📄 授權

本工具僅供學習和個人使用。使用本工具下載的內容請遵守相關版權法規和 YouTube 服務條款。

## 🔗 相關連結

- [yt-dlp 官方網站](https://github.com/yt-dlp/yt-dlp)
- [FFmpeg 官方網站](https://ffmpeg.org/)

## 📝 免責聲明

本工具僅供合法用途使用，使用者需自行承擔使用風險和法律責任。請勿用於下載受版權保護的內容並進行商業使用或重新發布。

