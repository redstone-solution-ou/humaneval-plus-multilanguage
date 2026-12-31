func sameStrings(_ a: [String], _ b: [String]) -> Bool {
    // Compares code points, because == on String uses canonical equivalence.
    return a.count == b.count
        && zip(a, b).allSatisfy { $0.unicodeScalars.elementsEqual($1.unicodeScalars) }
}

func check(_ c: Int, _ s: String, _ expected: [String]) {
    let result = wordsString(s)
    if !sameStrings(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
