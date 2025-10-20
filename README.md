# Destini
Learn to make iOS Apps with [The App Brewery](https://www.appbrewery.co) 📱 | Project Stub | (Swift 4.0/Xcode 9) - Destini App

Beginner: Download the starter project files as .zip and extract the files to your desktop.

Pro: Git clone to your Xcode projects folder.

## Finished App
![Finished App](https://github.com/londonappbrewery/Images/blob/master/Destini.gif)



Copyright © The App Brewery

---

# CSV/Excel/Markdown → Swift 題庫模組代碼產生器

本倉庫附帶一個命令列工具，可將題庫稿件（CSV/Excel + Markdown/圖片資產）轉為 Swift 原生題庫模組（SwiftPM），避免執行期解析與 I/O。

特性概覽：
- 輸入：CSV/Excel（題幹/選項/正確索引/解析/章節/難度/年份）+ Markdown/圖片資產。
- 輸出：按章節分檔的 Swift 檔（static let questions），同時生成 Chapter/Difficulty 型別安全 enum、資產清單及 SwiftPM 專案；支援多語系（每語系一個套件）。
- 自動切片：每檔約 100–150 題（可調）以控編譯時間。
- 校驗：重複題、答案有效性、圖片存在、LaTeX 符號冒煙檢查；輸出 HTML/CSV 報告與統計摘要。
- 效能：產生碼採用延後初始化策略（lazy chunk builder），避免一次性初始化全部題目；字串常量合併可再依需求擴充。
- CI：附 GitHub Actions 範本，PR 觸發生成與報表。

## 檔案位置
- 工具：`tools/questionbank_generator.py`
- 範例輸入：`examples/input/questions_zh-Hant.csv`
- 範例資產：`examples/assets/`
- 範例輸出（可由 CI 生成）：`examples/output/`

## CSV 欄位約定
- 必填：`id, chapter, difficulty, stem, correct_index`
- 選填：`locale, year, explanation`
- 選項欄位：支援 `option_1..option_n` 或 `optionA..F` 形式
- `correct_index` 預設為 1-based（第一個選項為 1）；可用 `--zero-based` 改為 0-based。

## 使用方式
1) 以 Python 執行（建議 3.9+）：

```
python3 tools/questionbank_generator.py \
  --input examples/input/questions_zh-Hant.csv \
  --assets examples/assets \
  --output examples/output \
  --package-name QuestionBank \
  --locale zh-Hant \
  --chunk-min 100 --chunk-max 150 \
  --lazy --copy-assets
```

執行完成後，會在 `examples/output/QuestionBank_zh-Hant` 生成可直接加入 Xcode 的 SwiftPM 套件：
- `Package.swift`
- `Sources/QuestionBank_zh-Hant/Model.swift`（Question 模型）
- `Sources/QuestionBank_zh-Hant/Chapter.swift`、`Difficulty.swift`
- `Sources/QuestionBank_zh-Hant/Generated/<章節>/<切片>.swift`
- `Sources/QuestionBank_zh-Hant/Chapter+Questions.swift`
- `Sources/QuestionBank_zh-Hant/Resources/AssetsManifest.json`（資產清單；若加上 `--copy-assets` 會同步拷貝圖片）

報告輸出於 `examples/output/reports/`：
- `summary.json`、`report.html`、`report.csv`

## 多語系
- 支援每列 `locale` 欄位；若缺省則使用 `--locale`；生成時會以 `QuestionBank_<locale>` 拆分為多個 SwiftPM 套件。

## 整合到 App
- 推薦以 Swift Package 方式整合：
  - Xcode → File → Add Packages… → 選擇本倉庫路徑或將生成的 `QuestionBank_<locale>` 目錄作為本地套件加入。
  - 程式碼中 `import QuestionBank_zh-Hant` ⇒ 使用 `Chapter`、`Difficulty`、`QuestionBankAPI.all()` 等 API。

## GitHub Actions（CI）
- 工作流程：`.github/workflows/generate-questionbank.yml`
- 在 PR 觸發，會對範例輸入執行生成並檢查產出。

## 開發備註
- Excel 需 `openpyxl`：`pip install openpyxl`
- LaTeX 檢查僅進行 `$`/`$$` 括號平衡冒煙測試；正式渲染請在 App 端或專用管線完成。
