func check(_ c: Int, _ x: Int, _ n: Int, _ expected: Bool) {
    let result = isSimplePower(x, of: n)
    if result != expected {
        print("case \(c): isSimplePower(\(x), of: \(n)) returned \(result), expected \(expected)")
        exit(1)
    }
}
