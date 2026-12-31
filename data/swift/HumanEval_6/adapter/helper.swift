func check(_ c: Int, _ parenString: String, _ expected: [Int]) {
    let result = parseNestedParens(parenString)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
