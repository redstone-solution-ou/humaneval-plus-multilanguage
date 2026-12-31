func check(_ c: Int, _ n: Int, _ p: Int, _ expected: Int) {
    let result = modp(n, p)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
