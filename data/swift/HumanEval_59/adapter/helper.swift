func check(_ c: Int, _ n: Int, _ expected: Int) {
    let result = largestPrimeFactor(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
