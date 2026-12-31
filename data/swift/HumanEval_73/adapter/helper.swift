func check(_ c: Int, _ arr: [Int], _ expected: Int) {
    let result = smallestChange(arr)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
