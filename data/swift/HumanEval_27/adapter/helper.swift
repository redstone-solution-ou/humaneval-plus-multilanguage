func check(_ c: Int, _ string: String, _ expected: String) {
    let result = flipCase(string)
    // String == uses canonical equivalence, so compare the code points.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
