func check(_ c: Int, _ list: [Int], _ expected: [Int]) {
    let result = sortThird(list)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
