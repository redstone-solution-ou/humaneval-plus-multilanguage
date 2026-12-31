func check(_ c: Int, _ number: Int, _ expected: String) {
    let result = intToMiniRoman(number)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): intToMiniRoman(\(number)) returned \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
