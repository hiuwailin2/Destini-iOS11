import Foundation

public enum Paper1QBank {
    public static var chapters: [ChapterID: () -> [Question]] = {
        var dict: [ChapterID: () -> [Question]] = [:]
        dict[Chapter01_BasicEconomicConcepts.id] = { Chapter01_BasicEconomicConcepts.questions }
        dict[Chapter02_DemandSupply.id] = { Chapter02_DemandSupply.questions }
        dict[Chapter03_Elasticity.id] = { Chapter03_Elasticity.questions }
        dict[Chapter04_MarketStructures.id] = { Chapter04_MarketStructures.questions }
        dict[Chapter05_MacroEconomy.id] = { Chapter05_MacroEconomy.questions }
        return dict
    }()

    public static func questions(for chapter: ChapterID) -> [Question]? {
        chapters.first { $0.key == chapter }?.value()
    }

    public static func allQuestions() -> [Question] {
        var all: [Question] = []
        for loader in chapters.values { all.append(contentsOf: loader()) }
        return all
    }
}
