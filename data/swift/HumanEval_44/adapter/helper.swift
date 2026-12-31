func check(_ c: Int, _ x: Int, _ base: Int, _ expected: String) {
    let result = changeBase(x, to: base)
    if result != expected {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
