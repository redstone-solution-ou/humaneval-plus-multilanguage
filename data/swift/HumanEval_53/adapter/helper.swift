func check(_ c: Int, _ x: Int, _ y: Int, _ expected: Int) {
    let result = add(x, y)
    if result != expected {
        print("case \(c): add(\(x), \(y)) returned \(result), expected \(expected)")
        exit(1)
    }
}
