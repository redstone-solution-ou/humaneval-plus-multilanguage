func check(_ c: Int, _ word: String, _ expected: String) {
    let result = getClosestVowel(word)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
