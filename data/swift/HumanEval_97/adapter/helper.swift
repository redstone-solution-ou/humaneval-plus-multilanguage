func check(_ c: Int, _ a: Int, _ b: Int, _ expected: Int) {
    let result = multiply(a, b)
    if result != expected {
        print("case \(c): multiply(\(a), \(b)) returned \(result), expected \(expected)")
        exit(1)
    }
}
