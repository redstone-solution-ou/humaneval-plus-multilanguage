func check(_ c: Int, _ x: Int, _ shift: Int, _ expected: String) {
    let result = circularShift(x, by: shift)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
