func check(_ c: Int, _ decimal: Int, _ expected: String) {
    let result = decimalToBinary(decimal)
    if result != expected {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
