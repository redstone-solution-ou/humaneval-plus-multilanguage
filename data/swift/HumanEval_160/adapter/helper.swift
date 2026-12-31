func check(_ c: Int, _ operators: [String], _ operands: [Int], _ expected: Int) {
    let result = doAlgebra(operators: operators, operands: operands)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
