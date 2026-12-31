func isClose(_ result: Double, _ expected: Double) -> Bool {
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ numbers: [Double], _ expected: (Double, Double)) {
    let result = findClosestElements(numbers)
    if !(isClose(result.0, expected.0) && isClose(result.1, expected.1)) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
