func check(_ c: Int, _ numbers: [Int], _ delimiter: Int, _ expected: [Int]) {
    let result = intersperse(numbers, delimiter: delimiter)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
