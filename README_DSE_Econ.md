DSE 經濟科 App（Swift 原生題庫版）— 交付說明

本分支提供：
- 可編譯 iOS App（Destini 範例 App 作為臨時 App target）
- 題庫模組骨架（Swift Package：ExamEconomicsHKDSE）與 50 題示例（Paper 1，5 個章節×各 10 題）
- 商店素材模板（繁中文案 / 關鍵字模板 / 審核備註模板）
- Fastlane 上傳與自動截圖腳本範本
- 單元測試樣例（判分規則 / 章節切片載入 / 供需與彈性）

目錄
- Destini/ 舊有 App 目標（可編譯，未改動）
- ExamEconomicsHKDSE/ Swift Package（題庫模組）
- StoreTemplates/ App Store 文案模板
- fastlane/ Fastlane 腳本（需在本機設定 Apple 帳戶與 bundle id）

快速開始（題庫模組）
1. 以 Xcode 將 ExamEconomicsHKDSE 作為「本地套件」加入 App 專案
2. App 內 `import ExamEconomicsHKDSE`
3. 取用章節題庫：
   ```swift
   let chapter = Chapter01_BasicEconomicConcepts.id
   let questions = Paper1QBank.questions(for: chapter) ?? []
   ```
4. 判分：
   ```swift
   let result = ScoringRule.score(question: q, selectedIDs: ["A"]) // 單選/多選
   ```
5. 專屬工具：
   - 供需模型：`SupplyDemandModel(demand: LinearCurve(a: 20, b: -1), supply: LinearCurve(a: 2, b: 0.5))`
   - 彈性計算：`ElasticityCalculator.arcPriceElasticity(...)`
   - 宏觀速查：`MacroIndicators.common`

效能設計
- 章節以獨立 Swift 檔、`static let questions` 表示，天然延遲載入
- `BackgroundPreloader` 提供背景預載下一題/章
- 請將圖片/LaTeX 以資產圖形式置入 App 資源後，透過 `AssetRef` 引用

模擬考設定
- 使用 `MockExamConfig(paper: .paper1, timeLimitMinutes: 75, allowMarkForReview: true, allowBackNavigation: false)`

SM‑2 簡版複習
- `SM2.nextIntervalDays(previousInterval:repetitions:easeFactor:quality:)` 回傳下次間隔（天）、更新後的 ease factor 與重複次數

注意事項
- 此提交聚焦於題庫模組與範本；實際 App UI、數據持久化、Paper 2 擴充可在後續迭代中落地
- Fastlane 腳本為模板，需在 CI 或本機配置簽名與帳號後方可使用
