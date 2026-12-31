func check(_ c: Int, _ s0: String, _ s1: String, _ expected: Bool) {
    let result = sameChars(s0, s1)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
