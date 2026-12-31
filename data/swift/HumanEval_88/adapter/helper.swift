func check(_ c: Int, _ array: [Int], _ expected: [Int]) {
    let result = sortArray(array)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
