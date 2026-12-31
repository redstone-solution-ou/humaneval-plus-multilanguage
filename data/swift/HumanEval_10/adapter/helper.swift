func check(_ c: Int, _ string: String, _ expected: String) {
    let result = makePalindrome(string)
    // String equality uses canonical equivalence, so compare the Unicode scalars.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
