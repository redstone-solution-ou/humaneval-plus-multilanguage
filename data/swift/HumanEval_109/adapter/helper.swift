func check(_ c: Int, _ arr: [Int], _ expected: Bool) {
    let result = moveOneBall(arr)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
