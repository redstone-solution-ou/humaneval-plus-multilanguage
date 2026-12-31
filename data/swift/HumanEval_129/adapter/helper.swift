func check(_ c: Int, _ grid: [[Int]], _ k: Int, _ expected: [Int]) {
    let result = minPath(grid, k)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
