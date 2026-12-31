func check(_ c: Int, _ list: [Int], _ expected: Bool) {
    let result = monotonic(list)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
