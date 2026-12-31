func check(_ c: Int, _ planet1: String, _ planet2: String, _ expected: [String]) {
    let result = planetsBetween(planet1, planet2)
    let same = result.count == expected.count
        && zip(result, expected).allSatisfy { $0.unicodeScalars.elementsEqual($1.unicodeScalars) }
    if !same {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
