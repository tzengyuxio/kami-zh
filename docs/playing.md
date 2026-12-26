# 安裝與遊玩

## Windows（v1.1.0）

到 [Releases](https://github.com/tzengyuxio/kami-zh/releases) 下載 `kami-zh-v1.1.0-windows.exe`（內附 DOSBox-X）；
已經裝好 DOSBox-X 的人可以改用 `-windows-lite.exe`。修補程式只含譯文，需要自備 DOS/V 原版安裝後的 `KAMI` 資料夾。

1. 執行 exe，選擇原版的 `KAMI` 資料夾（不要選舊版修補程式產生的 `KAMI_ZH`）。
2. 按「安裝中文化」。原檔與存檔會先備份，之後按「還原原版」就能回到日文版。
3. 按「開始玩」。遊戲以滑鼠操作，片頭按一下滑鼠可以跳過。

`END.EXE`、`OPEN.EXE`、`SDATA.CIM`、`RPDATA.CIM` 損毀時可以跳過，之後換成完好的檔再補裝；
`MAIN.EXE`、`EVENT.DAT` 不符時不能安裝。

要接著玩舊版 `KAMI_ZH` 的進度，把 `SAVEDATA.DAT` 與 `USERDISK.DIR` **兩個檔都**複製到 `KAMI`；
少了 `USERDISK.DIR`，遊戲會清空存檔。

首次執行若出現 SmartScreen 警告，按「其他資訊」→「仍要執行」。

## macOS（v1.0.1）

下載 [v1.0.1](https://github.com/tzengyuxio/kami-zh/releases/tag/v1.0.1) 的 `kami-zh-patch-v1.0.1-macos.zip`，譯文與 v1.1.0 相同。

1. 把 `kami-zh-patch` 放進 `KAMI` 資料夾（或旁邊）執行，也可以把 `KAMI` 資料夾拖到程式上。
2. 程式會在旁邊建立 `KAMI_ZH`，裡面就是中文版；原本的 `KAMI` 不會被修改。
   檔案不符時會列出原因，可跳過的檔案與 Windows 版相同。
3. 照下面「用 DOSBox-X 遊玩」的說明啟動。

若被系統擋下，先執行 `xattr -d com.apple.quarantine kami-zh-patch`。

## 網頁版（開發中）

尚未部署，目前只能用 `tools/web.sh serve` 在本機測試（需要 `game/KAMI`，見 `docs/development.md`）。
完成後不必安裝模擬器，直接在瀏覽器裡玩：第一次打開時選擇
DOS/V 原版的 `KAMI` 資料夾或 zip，驗證與中文化都在瀏覽器裡完成，檔案不會上傳；原版檔會存在
該瀏覽器裡，之後直接按「開始遊戲」。遊戲內存檔會自動保存；快照可以隨時保存整個遊戲狀態（迷宮裡也能用）：
F6 快速保存、F7 快速載入，工具列的「快照」另有 8 格可選。存檔與快照只在同一台電腦的同一個瀏覽器裡，清除網站資料就會消失。

## 用 DOSBox-X 遊玩 DOS/V 遊戲

這是日文 DOS/V 遊戲。一般的 DOSBox 不支援 DOS/V，畫面會沒有漢字，請用
[DOSBox-X](https://dosbox-x.com/)。壓縮檔附的 `kami-zh.conf` 已設定好，
把其中 `mount c` 那行改成 `KAMI_ZH` 所在的資料夾後啟動：

```sh
dosbox-x -conf kami-zh.conf
```

（Windows 可建立 `dosbox-x.exe` 的捷徑，在「目標」後加上 `-conf "D:\Games\kami-zh.conf"`。）
也可以不用設定檔，自己在 DOSBox-X 裡操作，要點是：

1. **開啟 DOS/V 模式**：設定檔 `[dosv]` 區段寫 `dosv = jp`（不是 `[dos]` 區段）。
   沒開的話，對話框會畫出來但裡面沒有字。
2. **A: 要是真正的軟碟映像**：遊戲會檢查軟碟機，掛載資料夾當 A: 時，
   標題選單會卡住、無法開始新遊戲。在 DOSBox-X 裡輸入：

   ```
   mount c "D:\Games"
   c:
   imgmake da.img -t fd_1440
   imgmount a c:\da.img -t floppy
   copy c:\KAMI_ZH\BDISK.VER a:\
   cd KAMI_ZH
   KAMI.COM
   ```

3. **從 `KAMI.COM` 啟動**：它會安裝遊戲需要的 INT 65h，直接跑 `MAIN.EXE` 只有黑畫面。
4. **遊戲完全用滑鼠操作**：橘色方框是游標，鍵盤方向鍵無效。

存檔會記下開新遊戲當時的人名與村名，日文版的舊存檔接著玩時這些名稱仍是日文，
建議用中文版重新開始。
