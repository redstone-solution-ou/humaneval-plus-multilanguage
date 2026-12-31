func check(_ c: Int, _ text: String, _ expected: Bool) {
    let result = checkIfLastCharIsALetter(text)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
