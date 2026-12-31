func check(_ c: Int, _ n: Int, _ expected: [Int]) {
    let result = countUpTo(n)
    if result != expected {
        print("case \(c): countUpTo(\(n)) returned \(result), expected \(expected)")
        exit(1)
    }
}
