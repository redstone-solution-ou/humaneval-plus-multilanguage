func check(_ c: Int, _ value: String, _ expected: Int) {
    let result = closestInteger(to: value)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
