func isClose(_ result: Double, _ expected: Double) -> Bool {
    if result == expected { return true }
    if result.isNaN && expected.isNaN { return true }
    if !result.isFinite || !expected.isFinite { return false }
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ numbers: [Double], _ expected: Double) {
    let result = meanAbsoluteDeviation(numbers)
    if !isClose(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
