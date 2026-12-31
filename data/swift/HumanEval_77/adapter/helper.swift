func check(_ c: Int, _ a: Int, _ expected: Bool) {
    let result = isCube(a)
    if result != expected {
        print("case \(c): isCube(\(a)) returned \(result), expected \(expected)")
        exit(1)
    }
}
