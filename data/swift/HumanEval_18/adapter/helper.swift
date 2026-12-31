func check(_ c: Int, _ string: String, _ substring: String, _ expected: Int) {
    let result = howManyTimes(string, substring)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
