---
status: in-progress
created: 2026-12-27
from: tbh-patcher
sources:
  - tbh-patcher@c58ad61:docs/recipes.md
  - tbh-patcher@c58ad61:docs/projects.md
  - tbh-patcher@c58ad61:app/README.md
---

# 改用 tbh-patcher 出修補程式

## 結論

比照 genpei-zh，用 tbh-patcher 的跨平台修補程式（`tbh app`）打包《神々の大地》，出 windows、windows-lite、macos、macos-lite 四個檔。玩家在視窗裡安裝、還原，按「開始玩」就用 DOSBox-X 開遊戲；非 lite 版內附 DOSBox-X。

原本只交代打包；使用者 2026-12-27 後來准許 Windows 測試通過後上傳。網站也由使用者決定改成 v1.1.0。

## 為什麼由這裡做

中文化專案管裝什麼、裝到哪、給玩家看什麼字；tbh-patcher 管格式與安裝程式。分工見 tbh-patcher 的 `docs/projects.md`。

## 已定與未定

- 已定：
  - 可參考的範本是 genpei-zh 的 `tbh/genpei-zh.json`、`tbh/genpei-zh.conf`、`tools/tbh.sh`（在 `feat/tbh-recipe` 分支，還沒 commit）。
  - `Main.exe` 之類的 KOEI 壓縮執行檔，如果差異檔太大，配方可用 `unpack: "koei-exe"`，先解壓再比對；適不適用要實際試。
  - DOSBox-X 設定檔放遊戲資料夾的 `simagame/`，用 `mount c .`，工作目錄是遊戲根目錄。
  - 主圖用遊戲標題畫面，比例 320:150，標題要完整（使用者對源平合戰的要求）。
  - macOS 內附版只支援 Apple Silicon（使用者決定）。
  - 版號照 tbh-patcher 的規則；網站上現在是 v1.0.1，換成新的修補程式屬於「次」，應是 1.1.0。
- 未定：
  - 舊版修補程式另外產生 `KAMI_ZH` 資料夾、原資料夾不動；新版是直接裝進遊戲資料夾並留備份。玩家已有的 `KAMI_ZH` 和存檔怎麼接，要在說明裡交代。
  - 遊戲用到的存檔檔名要列進 `saves`，由這裡確認。

測試：安裝後與乾淨建置逐檔相同、存檔與讀檔、片頭與結局、聲音、還原後與原版相同。Windows 測試機要等 civ4-zh 和 koei-zh 用完，先用 macOS 測。

## 考慮過但放棄的做法

- 沿用現在的命令列修補程式：玩家要自己裝 DOSBox-X、設定也要自己接，新版就是為了省掉這些。

## 現況（2026-12-27）

v1.1.0 的 Windows 兩個檔已發布在 GitHub Releases（Pre-release，tag 指向 87dc77d），同頁附 DOSBox-X 原始碼（GPLv2 要求）。macOS 兩個檔只在 `build/`，未發布。安裝程式用 tbh-patcher 698f780 編。做法寫在 `docs/development.md`「圖形介面修補程式」。

Windows 10 測過（發布的就是這兩個檔）：

- 內附版：壞的 `END.EXE` 跳過安裝、換好檔後補裝（與建置逐檔相同）、開始玩、片頭、讀第 1 欄存第 2 欄（逐 byte 相同，其他欄不變）、還原（除存檔外與原版相同）。
- lite 版：找不到 DOSBox-X 的提示、手動指定、安裝、開遊戲到片頭、還原。
- 聲音只看系統音量表：開遊戲前是 0，播片頭時一直有訊號；沒有人聽過喇叭。

macOS（Apple Silicon，內附的 DOSBox-X）測過：

- 安裝後與乾淨建置逐檔相同（路徑含中文與空格也可以）；玩過再還原，除了存檔與 `tbh-backup/` 都與原版相同。
- 選到已中文化的資料夾會被擋下，遊戲檔不變。
- 片頭播完到標題、按滑鼠跳過片頭進主選單；開新遊戲到取名畫面。
- 讀第 1 欄、存到第 2 欄：內容與讀入的進度逐 byte 相同，其他欄不變。
- 日文版存檔：用原版開新遊戲、在地圖存第 1 欄，裝中文版後讀得到、進得了地圖，介面是中文，人名維持日文（存檔裡的村名也仍是日文，沒有走到村落畫面看）。
- 結局播到最後的劍與天空；片頭與結局的錄影音軌有聲音。
- 內附版 `.dmg` 成品，按鈕用輔助使用（AXPress）按：`END.EXE` 結尾改成 `0xF6` → 列出原因、確認跳過 → 安裝（其他檔與建置相同，`END.EXE` 不動）→ 開始玩 → 換成好的 → 補裝（與建置相同）→ 還原（與原版相同）。
- 安裝核心：四個可跳過的檔分別損壞、同時損壞，都能跳過與還原；`MAIN.EXE`、`EVENT.DAT` 損壞會被擋下，遊戲檔不變。跳過壞的 `END.EXE` 後，遊戲能開到取名畫面。
- 片頭、結局、存讀檔與日文版存檔是用前一次打包測的；這次只改了 `EVENT.DAT` 的放法與可跳過的檔，安裝後的內容相同。

遊戲內的測試多半以 DOSBox-X 的加速模式與腳本化滑鼠進行。

## 下一步

1. 網站的下載連結改指向 v1.1.0：使用者 2026-12-27 決定，已請 simagame-site 改。
2. macOS 簽章與公證後，補發 macOS 兩個檔，並附 tbh-patcher 的 `app/dosbox-x/build-macos.sh`。
3. 人工用實際速度玩一段，聽喇叭的聲音。

沒測：Windows 11、Windows 上的結局、macOS lite 版實際開遊戲、Intel Mac、從頭玩到破關。

## 負面結論

- `MAIN.EXE` 等執行檔沒有 KOEI 壓縮，不需要 `unpack: "koei-exe"`。
- 只搬 `SAVEDATA.DAT` 不行：少了 `USERDISK.DIR`，遊戲會清空存檔。已寫進修補程式的提示。

## 未收尾

- 遊戲名稱統一用「神々の大地 ～古事記外伝～」（使用者 2026-12-27 決定），配方已是這個寫法，要改的是網站。
