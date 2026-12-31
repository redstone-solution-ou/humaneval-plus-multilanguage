func check(_ c: Int, _ num: String, _ expected: Int) {
    let result = hexKey(num)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
