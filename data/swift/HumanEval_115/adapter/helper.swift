func check(_ c: Int, _ grid: [[Int]], _ capacity: Int, _ expected: Int) {
    let result = maxFill(grid, capacity: capacity)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
