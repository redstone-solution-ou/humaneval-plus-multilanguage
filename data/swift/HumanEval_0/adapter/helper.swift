func check(_ c: Int, _ numbers: [Double], _ threshold: Double, _ expected: Bool) {
    let result = hasCloseElements(numbers, threshold: threshold)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
