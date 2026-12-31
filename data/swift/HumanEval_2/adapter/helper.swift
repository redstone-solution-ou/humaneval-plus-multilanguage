func isClose(_ result: Double, _ expected: Double) -> Bool {
    if result == expected {
        return true
    }
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ number: Double, _ expected: Double) {
    let result = truncateNumber(number)
    if !isClose(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
