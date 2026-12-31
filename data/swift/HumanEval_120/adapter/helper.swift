func check(_ c: Int, _ arr: [Int], _ k: Int, _ expected: [Int]) {
    let result = maximum(arr, k)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
