func check(_ c: Int, _ string: String, _ expected: Int) {
    let result: Int = strlen(string)
    if result != expected {
        print("case \(c): strlen(\(string.debugDescription)) returned \(result), expected \(expected)")
        exit(1)
    }
}
