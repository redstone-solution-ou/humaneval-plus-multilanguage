func check(_ c: Int, _ a: Int, _ b: Int, _ expected: Int) {
    let result = greatestCommonDivisor(a, b)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
