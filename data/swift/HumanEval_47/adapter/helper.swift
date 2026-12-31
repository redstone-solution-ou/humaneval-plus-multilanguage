func check(_ c: Int, _ l: [Double], _ expected: Double) {
    let result = median(l)
    let tolerance = 1e-06 + 1e-7 * abs(expected)
    if !(abs(result - expected) <= tolerance) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
