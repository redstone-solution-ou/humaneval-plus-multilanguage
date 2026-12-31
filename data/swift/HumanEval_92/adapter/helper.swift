func check(_ c: Int, _ x: Number, _ y: Number, _ z: Number, _ expected: Bool) {
    let result = anyInt(x, y, z)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
