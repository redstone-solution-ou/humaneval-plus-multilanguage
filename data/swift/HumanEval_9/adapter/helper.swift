func check(_ c: Int, _ numbers: [Int], _ expected: [Int]) {
    let result = rollingMax(numbers)
    if result != expected {
        print("case \(c): rollingMax(\(numbers)) returned \(result), expected \(expected)")
        exit(1)
    }
}
