import XCTest
@testable import ExamEconomicsHKDSE

final class ElasticityAndSupplyDemandTests: XCTestCase {
    func testArcElasticity() {
        let e = ElasticityCalculator.arcPriceElasticity(q1: 10, q2: 14, p1: 5, p2: 4)
        XCTAssertGreaterThan(e, 1.0)
    }

    func testIntersection() {
        let demand = LinearCurve(a: 20, b: -1)
        let supply = LinearCurve(a: 2, b: 0.5)
        let model = SupplyDemandModel(demand: demand, supply: supply)
        let (q, p) = model.intersection()
        XCTAssertEqual(round(q * 10) / 10.0, 12.0, "Q ≈ 12.0")
        XCTAssertEqual(round(p * 10) / 10.0, 8.0, "P ≈ 8.0")
    }
}
