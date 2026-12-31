func check(_ c: Int, _ game: [Int], _ guess: [Int], _ expected: [Int]) {
    let result = compare(game, guess)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
