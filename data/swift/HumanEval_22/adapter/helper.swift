func check(_ c: Int, _ values: [Any], _ expected: [Int]) {
    let result = filterIntegers(values)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
