func isClose(_ result: Double, _ expected: Double) -> Bool {
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ numbers: [Double], _ expected: [Double]) {
    let result = rescaleToUnit(numbers)
    let matches = result.count == expected.count
        && zip(result, expected).allSatisfy { isClose($0, $1) }
    if !matches {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
