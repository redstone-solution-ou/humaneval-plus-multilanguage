func check(_ c: Int, _ numbers: [Int], _ expected: Int) {
    let result = add(numbers)
    if result != expected {
        print("case \(c): add(\(numbers)) returned \(result), expected \(expected)")
        exit(1)
    }
}
