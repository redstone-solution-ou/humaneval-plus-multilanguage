func check(_ c: Int, _ x: String, _ n: String, _ expected: Bool) {
    let result = simplify(x, n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
