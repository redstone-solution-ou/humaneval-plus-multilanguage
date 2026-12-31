func check(_ c: Int, _ a: Double, _ b: Double, _ side: Double, _ expected: Double) {
    let result = triangleArea(a, b, side)
    if !(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
