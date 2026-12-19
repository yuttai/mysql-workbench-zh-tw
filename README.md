# MySQL Workbench 繁中漢化

### 專案說明

[MySQL Workbench](https://dev.mysql.com/downloads/workbench/) 是提供給資管庫管理員及開發者的官方圖形化使用者介面。在 Windows 下的使用者可於 Oracle 官方網站直接下載含 MySQL Server、Workbrench 及其他套件的 [MySQL Installer for Windows](https://dev.mysql.com/downloads/installer/)一次裝好常用的所有 MySQL 工具。Linux 和 Mac OS X 上的使用者也可以於單獨安裝 MySQL Workbench 及其他套件。

雖然 MySQL 還是世界上最多人使用的資料庫軟體之一，不論於 [Stack Overflow 問卷統計的結果](https://survey.stackoverflow.co/2023/)、[DB-Engines 的排名](https://db-engines.com/en/ranking)還是[Red9 的排名](https://red9.com/database-popularity-ranking/)，MySQL 皆排名第二。但 MySQL 官方早於 [2016 年就已於官方論壇宣布在可預見的未來不打算進行國際化](https://forums.mysql.com/read.php?152,652539,652543)。但很多資料庫的初學者不見得熟悉英文，全英文的界面及使用環境可能會對初學者造成障礙。對台灣的使用者而言，GitHub 上也只有[簡體中文化的功能表](https://github.com/web-zyh/mysql-workbench-zh-cn)，為提供繁體中文初學者友善的學習環境，本專案會將簡中漢化的結果進一步繁中漢化，並進一步漢化簡中功能表中沒有漢化到的部份。

## 文件說明

各語系資源成對放置，例如：

* `main_menu_en.xml`：英文原始檔
* `main_menu_zh.xml`：繁體中文檔
* `main_menu.xml`：MySQL Workbench實際使用的符號連結名稱

保留 `_en.xml` 與 `_zh.xml` 英文原始檔，主要是方便日後與 Workbench 的原始選單進行比對。新增或刪除項目時也比較容易辨識翻譯內容的變化。

## 安裝與語系切換

> 支援版本：MySQL Workbench 8.0.x

### 1. 下載並取得安裝目錄

1. 從 GitHub下載此專案的 ZIP檔案並解壓縮，或使用 `git clone` 複製此專案。
2. 關閉 MySQL Workbench。
3. 在Windows的搜尋列或開始選單中找到 MySQL Workbench。
4. 右鍵選擇「開啟檔案位置」，再進入Workbech的安裝目錄。

Workbench 的 `data`資料夾通常位於：

```text
C:\Program Files\MySQL\MySQL Workbench 8.0\data\
```

安裝前請先備份原有的 `data`資料夾。

### 2. 安裝專案中的資料

將此專案的 `data`資料夾內容複製到Workbench安裝目錄中的 `data`資料夾。請保留原本的檔案結構，不要只複製單一 XML檔案。

若所有檔案都已包含在Workbench的 `data`資料夾中，接著執行適當的PowerShell腳本建立符號連結。

### 3. 建立繁體中文或英文連結

在一般的 VS Code或PowerShell終端中執行繁體中文脚本：

```powershell
& "C:\Program Files\MySQL\MySQL Workbench 8.0\data\mklink_zh_xml.ps1"
```

建立英文連結：

```powershell
& "C:\Program Files\MySQL\MySQL Workbench 8.0\data\mklink_en_xml.ps1"
```

腳本需要在Windows的「管理員權限」下建立或替換符號連結。如果目前不是管理員，包裝腳本會透過UAC要求權限並重新執行。

若 Workbench的安裝位置不是預設路徑，請先切換到實際的 `data`資料夾，再執行位於該資料夾中的包裝腳本。

## 腳本說明

* `mklink_xml.ps1`：共同邏輯，接收 `_en` 或 `_zh`參數。
* `mklink_en_xml.ps1`：呼叫共用腳本並處理所有 `*_en.xml`檔案。
* `mklink_zh_xml.ps1`：呼叫共用腳本並處理所有 `*_zh.xml`檔案。

共用腳本會：

1. 掃描所有符合語系後綴的XML檔案。
2. 建立符號連結 `main_menu.xml`；依參數指向 `main_menu_en.xml` 或 `main_menu_zh.xml`。
3. 若目的檔案是既有符號連結，就刪除後重建。
4. 若目的檔案是一般檔案或資料夾，就拒絕覆寫並停止，以避免刪除原始內容。

重新開啟 MySQL Workbench後，繁體中文介面應顯示在視窗左上方的本地化選單。成功切換後也可以再次執行另一個語系腳本。

## 疑難排解

* 如果無法開啟 Workbench，確認實際使用的XML檔案名稱與安裝目錄中的原始檔案一致。
* 如果連結指向了錯誤的語系檔案，重新執行對應的 `_en`或 `_zh`腳本。
* 如果提示「Refusing to overwrite...」，表示目的檔案不是符號連結；請先確認備份與用途，再手動處理該檔案。
* 新增語系檔案後，只要檔名符合 `*_en.xml`或 `*_zh.xml`，對應的腳本會在下次執行時自動建立連結，不需要修改腳本中的固定檔案清單。

## 翻譯幫忙

如果想要幫忙翻譯，請把MySQL檔案中的 `<caption>`文字由英文翻成中文。若翻譯內容或語句有任何不通順之處，也歡迎在GitHub回報或提交修正。
