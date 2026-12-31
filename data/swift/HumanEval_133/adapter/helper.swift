func check(_ c: Int, _ numbers: [Double], _ expected: Int) {
    let result = sumSquares(numbers)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
