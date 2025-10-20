import XCTest
@testable import ExamEconomicsHKDSE

final class LazyLoadTests: XCTestCase {
    func testChapterSliceLoad() {
        let c1 = Chapter01_BasicEconomicConcepts.id
        let qs1 = Paper1QBank.questions(for: c1)
        XCTAssertEqual(qs1?.count, 10)

        let all = Paper1QBank.allQuestions()
        XCTAssertGreaterThanOrEqual(all.count, 50)
    }
}
