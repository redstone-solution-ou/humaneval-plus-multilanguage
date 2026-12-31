func check(_ c: Int, _ q: [Double], _ w: Double, _ expected: Bool) {
    let result = willItFly(q, w)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
