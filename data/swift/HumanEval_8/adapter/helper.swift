func check(_ c: Int, _ numbers: [Int], _ expected: (Int, Int)) {
    let result = sumProduct(numbers)
    if result.0 != expected.0 || result.1 != expected.1 {
        print("case \(c): got (\(result.0), \(result.1)), expected (\(expected.0), \(expected.1))")
        exit(1)
    }
}
