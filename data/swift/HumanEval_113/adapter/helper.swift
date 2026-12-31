func sameStrings(_ a: [String], _ b: [String]) -> Bool {
    guard a.count == b.count else { return false }
    for (x, y) in zip(a, b) {
        if !x.unicodeScalars.elementsEqual(y.unicodeScalars) {
            return false
        }
    }
    return true
}

func check(_ c: Int, _ strings: [String], _ expected: [String]) {
    let result = oddCount(strings)
    if !sameStrings(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
