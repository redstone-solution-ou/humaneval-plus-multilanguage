func check(_ c: Int, _ brackets: String, _ expected: Bool) {
    let result = correctBracketing(brackets)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
