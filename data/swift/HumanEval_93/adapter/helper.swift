func check(_ c: Int, _ message: String, _ expected: String) {
    let result = encode(message)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(String(reflecting: result)), expected \(String(reflecting: expected))")
        exit(1)
    }
}
