func check(_ c: Int, _ numbers: String, _ expected: String) {
    let result = sortNumbers(numbers)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
