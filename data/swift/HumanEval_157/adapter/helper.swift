func check(_ c: Int, _ sideA: Double, _ sideB: Double, _ sideC: Double, _ expected: Bool) {
    let result = rightAngleTriangle(sideA, sideB, sideC)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
