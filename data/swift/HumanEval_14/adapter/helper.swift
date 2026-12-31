// Compares code points, because == on String uses canonical equivalence.
func sameScalars(_ a: String, _ b: String) -> Bool {
    return a.unicodeScalars.elementsEqual(b.unicodeScalars)
}

func check(_ c: Int, _ string: String, _ expected: [String]) {
    let result = allPrefixes(string)
    if !result.elementsEqual(expected, by: sameScalars) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
