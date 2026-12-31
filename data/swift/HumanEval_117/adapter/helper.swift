func check(_ c: Int, _ s: String, _ n: Int, _ expected: [String]) {
    let result = selectWords(s, n)
    let same = result.count == expected.count
        && zip(result, expected).allSatisfy { pair in
            pair.0.unicodeScalars.elementsEqual(pair.1.unicodeScalars)
        }
    if !same {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
