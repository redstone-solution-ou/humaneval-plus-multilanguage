func check(_ c: Int, _ a: Int, _ expected: Bool) {
    let result = isMultiplyPrime(a)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
