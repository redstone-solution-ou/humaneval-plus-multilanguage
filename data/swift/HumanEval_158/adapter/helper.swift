func check(_ c: Int, _ words: [String], _ expected: String) {
    let result = findMax(words)
    // Compare the scalars: String equality uses canonical equivalence.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
