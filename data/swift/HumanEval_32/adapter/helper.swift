// The helper's own left-to-right sum of the terms xs[i] * x^i, in doubles.
func evaluateSum(_ coefficients: [Double], at x: Double) -> Double {
    var sum = 0.0
    for (i, coefficient) in coefficients.enumerated() {
        sum += coefficient * pow(x, Double(i))
    }
    return sum
}

func check(_ c: Int, _ xs: [Double], _ expected: Double) {
    let result = findZero(xs)
    let residual = abs(evaluateSum(xs, at: result))
    // A comparison with NaN is false, thus NaN is rejected.
    if result.isFinite && residual <= 1e-4 {
        return
    }
    if result.isFinite {
        // A root within d of the result: a zero or a change of sign.
        let d = 1e-6 * max(1.0, abs(result))
        let below = evaluateSum(xs, at: result - d)
        let above = evaluateSum(xs, at: result + d)
        if below == 0 || above == 0 || (below < 0 && above > 0) || (below > 0 && above < 0) {
            return
        }
    }
    print("case \(c): findZero returned \(result) with a residual of \(residual), expected a zero such as \(expected)")
    exit(1)
}
