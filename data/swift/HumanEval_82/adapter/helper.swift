func check(_ c: Int, _ string: String, _ expected: Bool) {
    let result = primeLength(string)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
