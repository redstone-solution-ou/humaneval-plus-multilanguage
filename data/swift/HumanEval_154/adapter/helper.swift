func check(_ c: Int, _ a: String, _ b: String, _ expected: Bool) {
    let result = cycpatternCheck(a, b)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
