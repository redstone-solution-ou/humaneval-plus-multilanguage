func check(_ c: Int, _ n: Int, _ expected: Bool) {
    let result = isEqualToSumEven(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
