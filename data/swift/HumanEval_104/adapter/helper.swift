func check(_ c: Int, _ x: [Int], _ expected: [Int]) {
    let result = uniqueDigits(x)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
