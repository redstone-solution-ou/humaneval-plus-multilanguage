func check(_ c: Int, _ numbers: [Int], _ expected: Bool) {
    let result = pairsSumToZero(numbers)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
