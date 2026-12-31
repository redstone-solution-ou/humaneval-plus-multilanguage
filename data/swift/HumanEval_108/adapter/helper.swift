func check(_ c: Int, _ numbers: [Int], _ expected: Int) {
    let result = countNums(numbers)
    if result != expected {
        print("case \(c): countNums returned \(result), expected \(expected)")
        exit(1)
    }
}
