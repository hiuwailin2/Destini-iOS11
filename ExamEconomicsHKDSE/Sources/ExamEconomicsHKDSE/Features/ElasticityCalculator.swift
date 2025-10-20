import Foundation

public enum ElasticityCalculator {
    // Point price elasticity of demand using slope and P/Q
    // E_d = (dQ/dP) * (P/Q) = (1/b) * (P/Q) for P = a + bQ  => dQ/dP = 1/b
    public static func pointPriceElasticity(demandCurve: LinearCurve, price: Double) -> Double {
        // Find Q at price on demand curve: price = a + bQ => Q = (P - a)/b
        let b = demandCurve.b
        let q = (price - demandCurve.a) / b
        let dQdP = 1.0 / b
        let elasticity = dQdP * (price / q)
        return elasticity
    }

    // Arc elasticity using midpoint formula
    public static func arcPriceElasticity(q1: Double, q2: Double, p1: Double, p2: Double) -> Double {
        let dq = q2 - q1
        let dp = p2 - p1
        let qbar = (q1 + q2) / 2.0
        let pbar = (p1 + p2) / 2.0
        if qbar == 0 || pbar == 0 { return 0 }
        return (dq / qbar) / (dp / pbar)
    }
}
