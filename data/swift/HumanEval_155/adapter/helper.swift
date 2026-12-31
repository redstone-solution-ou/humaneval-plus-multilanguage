func check(_ c: Int, _ num: Int, _ expected: (Int, Int)) {
    let result = evenOddCount(num)
    if result.even != expected.0 || result.odd != expected.1 {
        print("case \(c): got (\(result.even), \(result.odd)), expected (\(expected.0), \(expected.1))")
        exit(1)
    }
}
