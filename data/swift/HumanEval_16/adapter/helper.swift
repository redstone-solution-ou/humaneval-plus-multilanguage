func check(_ c: Int, _ string: String, _ expected: Int) {
    let result = countDistinctCharacters(string)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
