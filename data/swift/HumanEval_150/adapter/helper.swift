func check(_ c: Int, _ n: Int, _ x: Int, _ y: Int, _ expected: Int) {
    let result = xOrY(n, x, y)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
