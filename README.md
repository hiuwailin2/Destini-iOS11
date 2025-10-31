# DSE 歷史科考試練習 App

香港 DSE (Diploma of Secondary Education) 歷史科考試練習應用程式

## 功能特點

### Paper 1 (卷一)
包含以下題型，每類題型提供 3 條示範題目：
- 📚 **資料題** (Data-based Questions)
- 🔄 **比較題** (Comparison Questions)  
- 🔗 **因果關係題** (Cause and Effect Questions)

### Paper 2 (卷二)
包含以下題型，每類題型提供 3 條示範題目：
- ✍️ **論述題** (Essay Questions)
- 📖 **資料回應題** (Source-based Questions)

## 技術規格

- **開發框架**: SwiftUI
- **最低 iOS 版本**: iOS 13.0
- **Swift 版本**: 5.0
- **資料存儲**: 題目內容直接寫在代碼中

## 使用說明

1. 啟動 App 後選擇 Paper 1 或 Paper 2
2. 選擇想練習的題型
3. 瀏覽該題型的 3 條示範題目
4. 點擊題目查看詳細內容
5. 在答案輸入框中撰寫答案
6. 點擊「儲存答案」按鈕保存答案

## 專案結構

```
Destini/
├── DSEHistoryApp.swift          # App 入口點
├── AppDelegate.swift            # App 生命週期管理
├── Models.swift                 # 資料模型 (Question, QuestionType, QuestionBank)
├── ContentView.swift            # 主要導航視圖
├── PaperSelectionView.swift    # Paper 1/2 選擇頁面
├── QuestionTypeListView.swift  # 題型列表頁面
├── QuestionListView.swift      # 題目列表頁面
└── QuestionDetailView.swift    # 題目詳情與答題頁面
```

## 開發環境

- Xcode 11.0 或更新版本
- macOS 10.15 (Catalina) 或更新版本

---

Copyright © The App Brewery (Original Template)
Adapted for DSE History Exam Practice
