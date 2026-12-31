func isClose(_ result: Double, _ expected: Double) -> Bool {
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ numbers: [Double], _ expected: [Double]) {
    let result = getPositive(numbers)
    var matches = result.count == expected.count
    if matches {
        for i in 0..<expected.count {
            if !isClose(result[i], expected[i]) {
                matches = false
                break
            }
        }
    }
    if !matches {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
