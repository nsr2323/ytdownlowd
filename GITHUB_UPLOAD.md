# GitHub 上傳指南

## 📤 上傳步驟

### 1. 初始化 Git 倉庫

在專案資料夾中開啟命令提示字元或 Git Bash，執行：

```bash
git init
```

### 2. 添加檔案

```bash
git add .
```

**注意**：`.gitignore` 會自動排除以下檔案：
- `yt-dlp.exe` 和 `ffmpeg.exe`（執行檔太大，請用戶自行下載）
- 下載的影片檔案（*.mp4, *.webm 等）

### 3. 提交變更

```bash
git commit -m "Initial commit: YouTube 下載工具"
```

### 4. 在 GitHub 上創建新倉庫

1. 前往 https://github.com/new
2. 輸入倉庫名稱（例如：`youtube-downloader`）
3. 選擇 Public 或 Private
4. **不要**勾選「Initialize this repository with a README」
5. 點擊「Create repository」

### 5. 連接遠端倉庫並推送

GitHub 會顯示命令，類似這樣：

```bash
git remote add origin https://github.com/你的用戶名/倉庫名稱.git
git branch -M main
git push -u origin main
```

## ⚠️ 重要提醒

### 執行檔不會上傳

- `yt-dlp.exe` 和 `ffmpeg.exe` 已被 `.gitignore` 排除
- 這些檔案太大（約 100MB+），不適合上傳到 GitHub
- 用戶需要自行下載這些執行檔（見 README.md 說明）

### 建議在 README.md 中說明

確保 README.md 清楚說明用戶需要：
1. 下載 `yt-dlp.exe`
2. 下載 `ffmpeg.exe`（可選）

## 📋 上傳前的檢查清單

- [x] 已創建 `.gitignore` 文件
- [x] 已創建 `README.md` 文件
- [x] 已創建 `LICENSE` 文件
- [ ] 確認沒有敏感資訊（API 金鑰、密碼等）
- [ ] 確認沒有大型執行檔（會被 .gitignore 排除）
- [ ] 測試批次檔功能正常

## 🎯 上傳後的建議

1. **添加 Topics**：在 GitHub 倉庫頁面添加標籤，例如：
   - `youtube`
   - `downloader`
   - `yt-dlp`
   - `windows`
   - `batch-script`

2. **添加描述**：在倉庫描述中寫上簡短說明

3. **創建 Release**：如果未來有更新，可以創建 Release 版本

