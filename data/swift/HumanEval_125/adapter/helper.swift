func sameResult(_ a: SplitResult, _ b: SplitResult) -> Bool {
    switch (a, b) {
    case let (.words(x), .words(y)):
        // Compare code points: == on String uses canonical equivalence.
        return x.count == y.count
            && zip(x, y).allSatisfy { $0.unicodeScalars.elementsEqual($1.unicodeScalars) }
    case let (.oddLetterCount(x), .oddLetterCount(y)):
        return x == y
    default:
        return false
    }
}

func check(_ c: Int, _ txt: String, _ expected: SplitResult) {
    let result = splitWords(txt)
    if !sameResult(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
