func check(_ c: Int, _ musicString: String, _ expected: [Int]) {
    let result = parseMusic(musicString)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
