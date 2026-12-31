func check(_ c: Int, _ lst: [[Int]], _ x: Int, _ expected: [(Int, Int)]) {
    let result = getRow(lst, x)
    let matches = result.count == expected.count
        && zip(result, expected).allSatisfy { pair in
            pair.0.0 == pair.1.0 && pair.0.1 == pair.1.1
        }
    if !matches {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
