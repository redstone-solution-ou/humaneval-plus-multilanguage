func check(_ c: Int, _ arr: [Int], _ expected: [String]) {
    let result = byLength(arr)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
