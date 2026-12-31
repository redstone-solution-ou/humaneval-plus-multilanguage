func check(_ c: Int, _ lst1: [Int], _ lst2: [Int], _ expected: String) {
    let result = exchange(lst1, lst2)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(String(reflecting: result)), expected \(String(reflecting: expected))")
        exit(1)
    }
}
