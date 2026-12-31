func check(_ c: Int, _ sentence: String, _ expected: String) {
    let result = wordsInSentence(sentence)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): result \(String(reflecting: result)), expected \(String(reflecting: expected))")
        exit(1)
    }
}
