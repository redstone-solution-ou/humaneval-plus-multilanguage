func check(_ c: Int, _ s: String, _ expected: String) {
    let result = decodeShift(s)
    // Compare code points: == on String uses canonical equivalence.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
