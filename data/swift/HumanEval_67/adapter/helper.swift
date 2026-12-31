func check(_ c: Int, _ description: String, _ total: Int, _ expected: Int) {
    let result = fruitDistribution(description, total: total)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
