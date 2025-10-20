import Foundation
import CoreGraphics

public enum QuestionType: String, Codable, Equatable {
    case singleChoice
    case multipleChoice
    case trueFalse
    case shortAnswer
    case numeric
}

public struct Choice: Codable, Equatable, Identifiable {
    public let id: String
    public let text: String
    public let isCorrect: Bool
    public let assetName: String?

    public init(id: String, text: String, isCorrect: Bool = false, assetName: String? = nil) {
        self.id = id
        self.text = text
        self.isCorrect = isCorrect
        self.assetName = assetName
    }
}

public struct AssetRef: Codable, Equatable {
    public enum Kind: String, Codable { case image, latexImage }
    public let kind: Kind
    public let name: String

    public init(kind: Kind, name: String) {
        self.kind = kind
        self.name = name
    }
}

public struct ChapterID: Codable, Hashable, Equatable, CustomStringConvertible {
    public let code: String
    public let nameZH: String

    public init(code: String, nameZH: String) {
        self.code = code
        self.nameZH = nameZH
    }

    public var description: String { "\(code): \(nameZH)" }
}

public struct Question: Codable, Equatable, Identifiable {
    public let id: String
    public let chapter: ChapterID
    public let type: QuestionType
    public let textZH: String
    public let markdown: String?
    public let assets: [AssetRef]
    public let choices: [Choice]
    public let explanationZH: String?
    public let difficulty: Int

    public init(id: String,
                chapter: ChapterID,
                type: QuestionType,
                textZH: String,
                markdown: String? = nil,
                assets: [AssetRef] = [],
                choices: [Choice] = [],
                explanationZH: String? = nil,
                difficulty: Int = 2) {
        self.id = id
        self.chapter = chapter
        self.type = type
        self.textZH = textZH
        self.markdown = markdown
        self.assets = assets
        self.choices = choices
        self.explanationZH = explanationZH
        self.difficulty = max(1, min(5, difficulty))
    }
}

public protocol ChapterModule {
    static var id: ChapterID { get }
    static var questions: [Question] { get }
}

public enum Paper: String, Codable {
    case paper1
    case paper2
}

public struct MockExamConfig: Equatable, Codable {
    public let paper: Paper
    public let timeLimitMinutes: Int
    public let allowMarkForReview: Bool
    public let allowBackNavigation: Bool

    public init(paper: Paper, timeLimitMinutes: Int, allowMarkForReview: Bool = true, allowBackNavigation: Bool = false) {
        self.paper = paper
        self.timeLimitMinutes = timeLimitMinutes
        self.allowMarkForReview = allowMarkForReview
        self.allowBackNavigation = allowBackNavigation
    }
}

public enum AnswerResult: Equatable {
    case correct
    case incorrect
    case partial(Double) // 0.0 - 1.0
}

public struct ScoringRule {
    public static func score(question: Question, selectedIDs: Set<String>) -> AnswerResult {
        switch question.type {
        case .trueFalse, .singleChoice:
            let correctIDs = Set(question.choices.filter { $0.isCorrect }.map { $0.id })
            if correctIDs == selectedIDs { return .correct }
            return .incorrect
        case .multipleChoice:
            let correctIDs = Set(question.choices.filter { $0.isCorrect }.map { $0.id })
            if correctIDs.isEmpty { return .incorrect }
            let intersection = correctIDs.intersection(selectedIDs)
            let precision = intersection.count == 0 ? 0.0 : Double(intersection.count) / Double(selectedIDs.count)
            let recall = Double(intersection.count) / Double(correctIDs.count)
            let f1 = (precision + recall) == 0 ? 0.0 : (2 * precision * recall) / (precision + recall)
            if f1 >= 0.999 { return .correct }
            if f1 <= 0.001 { return .incorrect }
            return .partial(f1)
        case .shortAnswer, .numeric:
            // Requires rubric; treat as incorrect by default
            return .incorrect
        }
    }
}

public enum SM2 {
    public static func nextIntervalDays(previousInterval: Int, repetitions: Int, easeFactor: Double, quality: Int) -> (Int, Double, Int) {
        var ef = easeFactor
        let q = max(0, min(5, quality))
        ef = ef + (0.1 - (5 - Double(q)) * (0.08 + (5 - Double(q)) * 0.02))
        if ef < 1.3 { ef = 1.3 }
        var interval: Int
        var reps = repetitions
        if q < 3 {
            interval = 1
            reps = 0
        } else {
            switch reps {
            case 0: interval = 1
            case 1: interval = 6
            default: interval = Int(round(Double(previousInterval) * ef))
            }
            reps += 1
        }
        return (interval, ef, reps)
    }
}

public final class BackgroundPreloader {
    public static let shared = BackgroundPreloader()
    private let queue = DispatchQueue(label: "hk.dse.econ.qbank.preload", qos: .utility)

    public func preload<T>(_ work: @escaping () -> T, completion: ((T) -> Void)? = nil) {
        queue.async {
            let result = work()
            if let completion = completion {
                DispatchQueue.main.async { completion(result) }
            }
        }
    }
}
