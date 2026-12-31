func isClose(_ result: Double, _ expected: Double) -> Bool {
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ n: Int, _ expected: [Double]) {
    let result = tri(n)
    let matches = result.count == expected.count
        && zip(result, expected).allSatisfy { isClose($0, $1) }
    if !matches {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
