import XCTest
@testable import ExamEconomicsHKDSE

final class ScoringTests: XCTestCase {
    func testSingleChoiceScoring() {
        let chapter = ChapterID(code: "T", nameZH: "測試")
        let q = Question(
            id: "Q1", chapter: chapter, type: .singleChoice, textZH: "測試",
            choices: [Choice(id: "A", text: "a"), Choice(id: "B", text: "b", isCorrect: true)])
        XCTAssertEqual(ScoringRule.score(question: q, selectedIDs: ["B"]).self, AnswerResult.correct)
        XCTAssertEqual(ScoringRule.score(question: q, selectedIDs: ["A"]).self, AnswerResult.incorrect)
    }

    func testMultipleChoicePartial() {
        let chapter = ChapterID(code: "T", nameZH: "測試")
        let q = Question(
            id: "Q2", chapter: chapter, type: .multipleChoice, textZH: "測試",
            choices: [
                Choice(id: "A", text: "a", isCorrect: true),
                Choice(id: "B", text: "b", isCorrect: true),
                Choice(id: "C", text: "c")
            ])
        let r = ScoringRule.score(question: q, selectedIDs: ["A"]) // precision=1, recall=0.5 => f1=0.667
        switch r {
        case .partial(let f1):
            XCTAssertGreaterThan(f1, 0.6)
            XCTAssertLessThan(f1, 0.8)
        default:
            XCTFail("should be partial")
        }
    }
}
