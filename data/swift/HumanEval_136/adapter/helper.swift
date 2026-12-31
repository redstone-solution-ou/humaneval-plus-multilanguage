func describe(_ value: Int?) -> String {
    guard let value = value else { return "nil" }
    return String(value)
}

func check(_ c: Int, _ numbers: [Int], _ expected: (Int?, Int?)) {
    let result = largestSmallestIntegers(numbers)
    if result.largestNegative != expected.0 || result.smallestPositive != expected.1 {
        print("case \(c): got (\(describe(result.largestNegative)), \(describe(result.smallestPositive))), expected (\(describe(expected.0)), \(describe(expected.1)))")
        exit(1)
    }
}
