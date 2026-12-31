func check(_ c: Int, _ strings: [String], _ expected: String) {
    let result = matchParens(strings)
    if result != expected {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
