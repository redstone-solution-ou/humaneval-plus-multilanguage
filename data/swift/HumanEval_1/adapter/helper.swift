func check(_ c: Int, _ parenString: String, _ expected: [String]) {
    let result = separateParenGroups(parenString)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
