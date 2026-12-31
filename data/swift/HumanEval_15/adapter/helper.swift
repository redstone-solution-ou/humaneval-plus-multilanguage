func check(_ c: Int, _ n: Int, _ expected: String) {
    let result = stringSequence(n)
    // Compare code points, not canonically equivalent grapheme clusters.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
