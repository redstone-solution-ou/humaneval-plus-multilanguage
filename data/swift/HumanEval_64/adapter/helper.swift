func check(_ c: Int, _ s: String, _ expected: Int) {
    let result = vowelsCount(s)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
