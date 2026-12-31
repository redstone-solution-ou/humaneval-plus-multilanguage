func sameScalars(_ a: String, _ b: String) -> Bool {
    return a.unicodeScalars.elementsEqual(b.unicodeScalars)
}

func check(_ c: Int, _ words: [String], _ expected: [String]) {
    let result = sortedListSum(words)
    if !result.elementsEqual(expected, by: sameScalars) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
