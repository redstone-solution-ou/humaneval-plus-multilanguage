func check(_ c: Int, _ l1: [Int], _ l2: [Int], _ expected: [Int]) {
    let result = common(l1, l2)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
