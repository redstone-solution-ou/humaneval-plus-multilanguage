func check(_ c: Int, _ text: String, _ expected: String) {
    let result = removeVowels(text)
    // Compare code points: String's == treats canonically equivalent strings as equal.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
