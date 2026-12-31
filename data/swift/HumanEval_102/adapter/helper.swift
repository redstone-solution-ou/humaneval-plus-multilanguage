func check(_ c: Int, _ x: Int, _ y: Int, _ expected: Int) {
    let result = chooseNum(x, y)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
