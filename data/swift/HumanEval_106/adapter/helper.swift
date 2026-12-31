func check(_ c: Int, _ n: Int, _ expected: [Int]) {
    let result = f(n)
    if result != expected {
        print("case \(c): f(\(n)) returned \(result), expected \(expected)")
        exit(1)
    }
}
