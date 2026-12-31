func check(_ c: Int, _ n: Int, _ m: Int, _ expected: RoundedAverage) {
    let result = roundedAvg(n, m)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
