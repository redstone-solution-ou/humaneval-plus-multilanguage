func check(_ c: Int, _ a: String, _ b: String, _ expected: String) {
    let result = stringXor(a, b)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
