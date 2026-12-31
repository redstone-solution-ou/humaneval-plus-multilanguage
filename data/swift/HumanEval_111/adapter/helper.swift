func check(_ c: Int, _ test: String, _ expected: [Unicode.Scalar: Int]) {
    let result = histogram(test)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
