func describe(_ value: Int?) -> String {
    guard let value = value else { return "nil" }
    return String(value)
}

func check(_ c: Int, _ numbers: [Int], _ expected: Int?) {
    let result = nextSmallest(numbers)
    if result != expected {
        print("case \(c): got \(describe(result)), expected \(describe(expected))")
        exit(1)
    }
}
