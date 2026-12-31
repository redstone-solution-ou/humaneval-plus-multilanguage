func check(_ c: Int, _ n: Int, _ expected: String) {
    let result = solve(n)
    if result != expected {
        print("case \(c): solve(\(n)) returned \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
