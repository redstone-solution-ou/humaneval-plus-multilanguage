func check(_ c: Int, _ date: String, _ expected: Bool) {
    let result = isValidDate(date)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
