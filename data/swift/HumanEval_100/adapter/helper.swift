func check(_ c: Int, _ n: Int, _ expected: [Int]) {
    let result = makeAPile(n)
    if result != expected {
        print("case \(c): makeAPile(\(n)) returned \(result), expected \(expected)")
        exit(1)
    }
}
