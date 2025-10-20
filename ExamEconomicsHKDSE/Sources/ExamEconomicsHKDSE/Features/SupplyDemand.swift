import Foundation
import CoreGraphics

public struct LinearCurve: Equatable, Codable {
    // Form: P = a + bQ  (price as function of quantity)
    public let a: Double
    public let b: Double

    public init(a: Double, b: Double) {
        self.a = a
        self.b = b
    }

    public func price(forQ q: Double) -> Double { a + b * q }
}

public struct SupplyDemandModel: Equatable, Codable {
    public var demand: LinearCurve // b should be negative typically
    public var supply: LinearCurve // b should be positive typically

    public init(demand: LinearCurve, supply: LinearCurve) {
        self.demand = demand
        self.supply = supply
    }

    public func intersection() -> (q: Double, p: Double) {
        // Solve a_d + b_d Q = a_s + b_s Q  => Q = (a_s - a_d)/(b_d - b_s)
        let numerator = supply.a - demand.a
        let denom = demand.b - supply.b
        let q = numerator / denom
        let p = demand.price(forQ: q)
        return (q, p)
    }

    public func shiftedDemand(da: Double = 0, db: Double = 0) -> SupplyDemandModel {
        SupplyDemandModel(demand: LinearCurve(a: demand.a + da, b: demand.b + db), supply: supply)
    }

    public func shiftedSupply(da: Double = 0, db: Double = 0) -> SupplyDemandModel {
        SupplyDemandModel(demand: demand, supply: LinearCurve(a: supply.a + da, b: supply.b + db))
    }

    public func curvePoints(rangeQ: ClosedRange<Double>, steps: Int = 50) -> (demand: [CGPoint], supply: [CGPoint]) {
        let step = (rangeQ.upperBound - rangeQ.lowerBound) / Double(steps - 1)
        var d: [CGPoint] = []
        var s: [CGPoint] = []
        for i in 0..<steps {
            let q = rangeQ.lowerBound + Double(i) * step
            d.append(CGPoint(x: q, y: demand.price(forQ: q)))
            s.append(CGPoint(x: q, y: supply.price(forQ: q)))
        }
        return (d, s)
    }
}
