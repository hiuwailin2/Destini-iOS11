# ExamEconomicsHKDSE Swift Package

A native Swift question bank for HKDSE Economics. Designed for iOS 16+, zero-load by embedding questions directly in Swift sources by chapter.

Highlights
- Per-chapter static questions: `static let questions: [Question]`
- Practice and mock exam config types
- Scoring rules for objective questions
- Background preloader helpers
- Built-in tools: Supply/Demand model, Elasticity calculator, Macro indicators quick reference

Structure
- Sources/ExamEconomicsHKDSE
  - Models/: core models (Question, Choice, ChapterID, ScoringRule, SM2)
  - Features/: domain tools (SupplyDemand, ElasticityCalculator, MacroIndicators)
  - Paper1/Chapters/: chapter files each with `static let questions`
  - QBank/: aggregators for Paper 1
- Tests/ExamEconomicsHKDSETests: unit tests for scoring, loading, and features

Usage (App target)
- In Xcode, add this package via "Add Packages" or as a local package.
- Import `ExamEconomicsHKDSE` in your app code.
- Load a chapter: `let qs = Paper1QBank.questions(for: Chapter01_BasicEconomicConcepts.id)`
- Score a question: `let result = ScoringRule.score(question: q, selectedIDs: ["A"])`

Performance
- Chapters are static-lazy loaded per file, allowing delayed initialization
- Use `BackgroundPreloader.shared.preload { ... }` to prepare large attributed strings off the main thread

License
- Proprietary. Example questions provided for illustration.
