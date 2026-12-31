func check(_ c: Int, _ strings: [String], _ expected: String) {
    let result = concatenate(strings)
    // String == uses canonical equivalence, so compare the code points.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(String(reflecting: result)), expected \(String(reflecting: expected))")
        exit(1)
    }
}
