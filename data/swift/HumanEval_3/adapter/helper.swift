func check(_ c: Int, _ operations: [Int], _ expected: Bool) {
    let result = belowZero(operations)
    if result != expected {
        print("case \(c): belowZero returned \(result), expected \(expected)")
        exit(1)
    }
}
